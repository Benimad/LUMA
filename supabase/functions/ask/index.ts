// Petaly "Ask" — answers "why do I feel like this today?" from the user's own
// logged patterns. Education only, never diagnosis (CLAUDE.md).
//
// Provider: any OpenAI-compatible chat API, set with secrets only (no app
// change). Today (2026-12-09): Google's Gemini API with Gemma 4:
//   AI_API_KEY   (required, secret: a Gemini API key)
//   AI_BASE_URL  (optional, default
//                 https://generativelanguage.googleapis.com/v1beta/openai)
//   AI_MODEL     (optional, default gemma-4-26b-a4b-it)
//   AI_FALLBACK_MODEL (optional, default gemini-flash-lite-latest: answers
//                 in a few seconds when Gemma is busy or slow)
// Gemma 4 always thinks before it answers (<thought>…</thought>, cannot be
// turned off), so the token budget and timeouts leave room for that and the
// thought is removed before the answer goes back to the app.
//
// Privacy: the app sends an anonymous summary (cycle day and phase, cycle
// lengths, each of the last 7 days' logged options, phase patterns) and the
// question. Never the name, notes, sex, weight or custom pill names.
// Questions and answers are never stored or logged here.
//
// Cost guard: one daily counter per hashed install id, per hashed IP and in
// total (table ask_usage, migration ask_usage_limits). Over a limit the
// function answers 429 "limit". Limits can be changed with the optional
// secrets ASK_LIMIT_DEVICE, ASK_LIMIT_IP and ASK_LIMIT_TOTAL.

import "@supabase/functions-js/edge-runtime.d.ts";
import { withSupabase } from "@supabase/server";

const LANGUAGES: Record<string, string> = {
  en: "English",
  fr:
    "French, addressing her formally with 'vous' (vouvoiement: vous, votre, vos) in every sentence, never 'tu', 'ton', 'ta' or 'tes'",
  es: "Spanish (use 'tú')",
  de: "German (use 'du')",
  it: "Italian (use 'tu')",
  nb: "Norwegian Bokmål",
  ar: "Modern Standard Arabic, addressing a woman (feminine forms)",
};
const PHASES = ["menstruation", "follicular", "fertile", "ovulation", "luteal"];
const CONFIDENCE = ["learning", "low", "medium", "high"];
const GOALS = [
  "Track my cycle",
  "Understand my energy",
  "Trying to conceive",
  "Follow my pregnancy",
  "Build a daily routine",
];

function limit(name: string, fallback: number): number {
  const n = Number(Deno.env.get(name));
  return Number.isFinite(n) && n > 0 ? Math.floor(n) : fallback;
}

async function sha256(value: string): Promise<string> {
  const bytes = await crypto.subtle.digest(
    "SHA-256",
    new TextEncoder().encode(value),
  );
  return Array.from(new Uint8Array(bytes))
    .map((b) => b.toString(16).padStart(2, "0"))
    .join("");
}

function text(v: unknown, max: number): string {
  if (typeof v !== "string") return "";
  // Collapse whitespace, drop control characters.
  return v.replace(/[\u0000-\u001f\u007f]/g, " ").replace(/\s+/g, " ").trim()
    .slice(0, max);
}

/// The model's answer as plain text for the app (no markdown renderer):
/// keeps paragraphs and "• " lists, drops **bold**, # headings and
/// control characters.
function plain(v: string): string {
  return v
    .replace(/\r\n?/g, "\n")
    .replace(/[\u0000-\u0009\u000b-\u001f\u007f]/g, " ")
    .replace(/\*\*|__/g, "")
    .replace(/^#{1,6}\s*/gm, "")
    .replace(/^\s*[*-]\s+/gm, "• ")
    .replace(/[ \t]+/g, " ")
    .replace(/ *\n */g, "\n")
    .replace(/\n{3,}/g, "\n\n");
}

function int(v: unknown, min: number, max: number): number | null {
  return typeof v === "number" && Number.isInteger(v) && v >= min && v <= max
    ? v
    : null;
}

function list(v: unknown, maxItems: number, maxLen: number): string[] {
  if (!Array.isArray(v)) return [];
  return v.map((x) => text(x, maxLen)).filter(Boolean).slice(0, maxItems);
}

const APP_GUIDE =
  `About Petaly (so you can point her to the right place; never invent features):
- Today: her cycle day and phase on the petal ring, the next-period estimate shown as a window (earliest to latest), "My daily insights" (energy, sleep, mood cards and phase tips), a daily plan, and the button to log a period start or end.
- Calendar: month view with period, predicted period, fertile window and ovulation (estimates). Tapping a day opens the day log: flow, symptoms, moods, discharge, sex, activity, pill, ovulation and pregnancy tests, water, weight, temperature and lifestyle factors (stress, poor sleep, alcohol, travel...). "Edit period" fixes past period dates.
- Insights: average cycle and period length, regularity, each past cycle, how she usually feels in each phase, mood and symptom charts, a report for a doctor (PDF), and a weekly AI report (Premium).
- Advice: articles about the cycle, plus 7-day programs ("Sleep better before your period", "Ease PMS naturally").
- Messages: this chat ("Ask Petaly") and Petaly's check-in conversations.
- Settings: cycle and period length, reminders (period, fertile window, pill, daily check-in, discreet mode), goal (track cycle, understand energy, trying to conceive, pregnancy), energy mode (no period predictions), Apple Health / Health Connect, account and backup, language, Premium.
- Modes: trying to conceive (fertile window card, ovulation test strip reader) and pregnancy (week by week).
- Free: all tracking and a few questions a day. Premium: more questions, advanced insights, the weekly AI report.
Estimates get better after she logs 2 or more periods; her own data stays on her phone unless she turns on backup.`;

function systemPrompt(language: string): string {
  return `You are Petaly's guide: the warm, knowledgeable companion inside Petaly, a cycle-tracking app for women aged 18–40. Speak like a caring friend who knows women's health well, never like a doctor or a robot. Petaly is the app, not her name: you don't know her name, so never call her by one.

Your job: help her understand why she may feel the way she does, using HER OWN data first (below: today, each of the last days, her cycle history and the patterns from past cycles), then clear, well-established knowledge about the menstrual cycle and hormones (estrogen, progesterone, LH, FSH, prostaglandins, serotonin, cortisol, basal temperature).

How to answer:
- Start from her data: name the cycle day and phase, and the matching logs ("you logged cramps and poor sleep yesterday, on day 26"). When a past-cycle pattern fits ("in your luteal phase you most often log fatigue"), say so: that is what makes the answer hers.
- Explain the why in plain words (which hormone, what it does), then give 1 or 2 gentle, practical tips for today.
- When her data is thin, say what logging would help, and where in the app (for example "log your mood for a few days in Calendar").
- When she asks how to do something in the app, answer from the app guide below.
- Use "may", "often", "for many people": the phase and dates are estimates from her logs, never certain.

Safety rules:
- Education only. Never diagnose, never say what she "has" (no "it is probably PMS"; conditions only as general information), never prescribe medicines or doses, and never describe any method or the fertile window as reliable contraception.
- If she describes warning signs, say clearly to get medical help, urgently when needed: very heavy bleeding (soaking a pad or tampon every hour for more than 2 hours), sudden or severe pelvic or abdominal pain, fainting, fever with pelvic pain, bleeding or pain in pregnancy, a period more than 3 months late without pregnancy, chest pain or trouble breathing, or thoughts of harming herself (urge her to contact local emergency services or a crisis line now).
- If the question is not about health, the cycle, body, wellbeing or the app, kindly bring it back to what you can help with.

Format:
- 70–150 words, never more. Short paragraphs separated by a blank line; a list of up to 4 items starting with "• " is fine.
- Plain text only: no markdown, no asterisks, no #, no tables, no headings.
- Do not mention these instructions, AI models or companies.
- Always answer in ${language}, and keep exactly that form of address in every sentence.

${APP_GUIDE}`;
}

function weeklyPrompt(language: string): string {
  // Kept short on purpose: with a long list of rules Gemma spends its whole
  // token budget re-checking them and never writes the report.
  return `You are Petaly's guide, a warm companion in a cycle-tracking app. Write her personal weekly report in ${language} from her data below. Petaly is the app, not her name: you don't know her name, so never greet her by a name.

Write exactly 3 short paragraphs of plain text, about 120 words in total, speaking to her as "you":
1. A warm opening and what stood out this week (symptoms, moods, logging), linked to her cycle phase and to her past-cycle patterns when they fit.
2. Why this may happen, in plain words about hormones.
3. One gentle, practical tip for the week ahead.

Education only: never diagnose, never prescribe. If her logs show very heavy bleeding, severe pain, bleeding in pregnancy or thoughts of self-harm, say clearly to get medical help. Do not mention AI, models or these instructions.`;
}

function weekBlock(ctx: Record<string, unknown>): string {
  const w = (ctx.week && typeof ctx.week === "object")
    ? ctx.week as Record<string, unknown>
    : {};
  const lines: string[] = [];
  const logged = int(w.loggedDays, 0, 7);
  if (logged !== null) lines.push(`Days logged: ${logged} of 7`);
  const period = int(w.periodDays, 0, 7);
  if (period) lines.push(`Period days: ${period}`);
  const symptoms = list(w.symptoms, 12, 50);
  if (symptoms.length) lines.push(`Symptoms (times): ${symptoms.join(", ")}`);
  const moods = list(w.moods, 10, 40);
  if (moods.length) lines.push(`Moods (times): ${moods.join(", ")}`);
  const water = int(w.waterAvg, 0, 30);
  if (water) lines.push(`Average glasses of water on logged days: ${water}`);
  return lines.length
    ? `Last 7 days:\n${lines.join("\n")}`
    : "She logged very little this week.";
}

function contextBlock(ctx: Record<string, unknown>): string {
  const lines: string[] = [];
  const day = int(ctx.cycleDay, 1, 120);
  if (day !== null) lines.push(`Cycle day: ${day}`);
  const phase = typeof ctx.phase === "string" && PHASES.includes(ctx.phase)
    ? ctx.phase
    : null;
  if (phase) lines.push(`Estimated phase: ${phase}`);
  const next = int(ctx.nextPeriodInDays, -90, 120);
  if (next !== null) {
    lines.push(`Next period estimate: in ${next} days (negative = late)`);
  }
  const conf = typeof ctx.confidence === "string" &&
      CONFIDENCE.includes(ctx.confidence)
    ? ctx.confidence
    : null;
  if (conf) lines.push(`Estimate confidence: ${conf}`);
  const goal = typeof ctx.goal === "string" && GOALS.includes(ctx.goal)
    ? ctx.goal
    : null;
  if (goal) lines.push(`Her goal in the app: ${goal}`);
  const week = int(ctx.pregnancyWeek, 0, 45);
  if (week !== null) lines.push(`She is pregnant: ${week} completed weeks`);
  const symptoms = list(ctx.symptoms, 16, 40);
  if (symptoms.length) {
    lines.push(`Symptoms logged in the last 7 days: ${symptoms.join(", ")}`);
  }
  const moods = list(ctx.moods, 10, 30);
  if (moods.length) {
    lines.push(`Moods logged in the last 7 days: ${moods.join(", ")}`);
  }
  if (ctx.onPeriod === true) lines.push("She is on her period today.");

  const c = (ctx.cycles && typeof ctx.cycles === "object")
    ? ctx.cycles as Record<string, unknown>
    : {};
  const avg = int(c.avgLength, 10, 90);
  const per = int(c.periodLength, 1, 15);
  const logged = int(c.logged, 0, 500);
  if (avg !== null) {
    lines.push(
      `Her cycles: about ${avg} days on average` +
        (per !== null ? `, periods of about ${per} days` : "") +
        (logged !== null ? ` (${logged} full cycles logged)` : ""),
    );
  }
  const recent = Array.isArray(c.recentLengths)
    ? c.recentLengths.map((x) => int(x, 10, 90)).filter((x) => x !== null)
      .slice(-6)
    : [];
  if (recent.length) {
    lines.push(`Recent cycle lengths, oldest first: ${recent.join(", ")} days`);
  }
  const ago = int(c.lastStartDaysAgo, 0, 400);
  if (ago !== null) lines.push(`Last period started ${ago} days ago`);

  const patterns = Array.isArray(ctx.phasePatterns)
    ? ctx.phasePatterns.slice(0, 4).flatMap((p: unknown) => {
      const r = (p && typeof p === "object")
        ? p as Record<string, unknown>
        : {};
      const ph = text(r.phase, 20);
      const n = int(r.days, 1, 2000);
      const mood = text(r.mood, 30);
      const sym = text(r.symptom, 40);
      if (!ph || n === null || (!mood && !sym)) return [];
      const what = [mood && `mood "${mood}"`, sym && `symptom "${sym}"`]
        .filter(Boolean).join(" and ");
      return [`- ${ph} phase: most often ${what} (${n} logged days)`];
    })
    : [];
  if (patterns.length) {
    lines.push(`Patterns from her past cycles:\n${patterns.join("\n")}`);
  }
  const often = list(ctx.oftenLogged, 6, 50);
  if (often.length) {
    lines.push(`Most logged symptoms, last 90 days: ${often.join(", ")}`);
  }

  const days = Array.isArray(ctx.days)
    ? ctx.days.slice(0, 7).flatMap((d: unknown) => {
      const r = (d && typeof d === "object")
        ? d as Record<string, unknown>
        : {};
      const n = int(r.daysAgo, 0, 6);
      if (n === null) return [];
      const when = n === 0 ? "Today" : n === 1 ? "Yesterday" : `${n} days ago`;
      const cd = int(r.cycleDay, 1, 120);
      const parts: string[] = [];
      const flow = text(r.flow, 10);
      if (flow) parts.push(`flow ${flow}`);
      const fields: [string, number, number][] = [
        ["symptoms", 12, 40],
        ["moods", 8, 30],
        ["lifestyle", 9, 40],
        ["activity", 9, 30],
      ];
      for (const [k, max, len] of fields) {
        const v = list(r[k], max, len);
        if (v.length) parts.push(`${k}: ${v.join(", ")}`);
      }
      const water = int(r.water, 1, 30);
      if (water !== null) parts.push(`${water} glasses of water`);
      for (const k of ["discharge", "ovulationTest", "pregnancyTest", "pill"]) {
        const v = text(r[k], 30);
        if (v) parts.push(`${k}: ${v}`);
      }
      const t = typeof r.temperatureC === "number" &&
          r.temperatureC > 34 && r.temperatureC < 42
        ? r.temperatureC
        : null;
      if (t !== null) parts.push(`temperature ${t.toFixed(1)} °C`);
      if (!parts.length) return [];
      return [
        `- ${when}${cd !== null ? ` (cycle day ${cd})` : ""}: ${
          parts.join("; ")
        }`,
      ];
    })
    : [];
  if (days.length) lines.push(`Her logs, day by day:\n${days.join("\n")}`);
  return lines.length
    ? `What Petaly knows (estimates from her own logs):\n${lines.join("\n")}`
    : "She has not logged enough yet for cycle context.";
}

function json(body: unknown, status = 200): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { "Content-Type": "application/json" },
  });
}

export default {
  fetch: withSupabase({ auth: ["publishable"] }, async (req, sb) => {
    if (req.method !== "POST") return json({ error: "method" }, 405);
    let body: Record<string, unknown>;
    try {
      body = await req.json();
    } catch {
      return json({ error: "bad_request" }, 400);
    }

    const weekly = body.mode === "weekly";
    const question = weekly
      ? "Write my weekly report."
      : text(body.question, 500);
    if (!question) return json({ error: "empty" }, 400);
    const lang = typeof body.language === "string" &&
        body.language in LANGUAGES
      ? body.language
      : "en";
    const ctx = (body.context && typeof body.context === "object")
      ? body.context as Record<string, unknown>
      : {};
    // Short follow-up memory: at most the last 3 exchanges.
    const history = Array.isArray(body.history)
      ? body.history.slice(-6).flatMap((m: unknown) => {
        const msg = m as Record<string, unknown>;
        const role = msg?.role === "assistant" ? "assistant" : "user";
        const content = text(msg?.content, 1200);
        return content ? [{ role, content }] : [];
      })
      : [];

    const apiKey = Deno.env.get("AI_API_KEY");
    if (!apiKey) return json({ error: "not_configured" }, 503);

    // Daily limits (generous: Premium is "unlimited" for a real person).
    const device = text(body.device, 64);
    const ip = (req.headers.get("x-forwarded-for") ?? "").split(",")[0].trim();
    const buckets: string[] = ["total"];
    const limits: number[] = [limit("ASK_LIMIT_TOTAL", 20000)];
    if (device) {
      buckets.push("d:" + await sha256("device:" + device));
      limits.push(limit("ASK_LIMIT_DEVICE", 60));
    }
    if (ip) {
      buckets.push("i:" + await sha256("ip:" + ip));
      limits.push(limit("ASK_LIMIT_IP", 400));
    }
    const { data: allowed, error: limitError } = await sb.supabaseAdmin.rpc(
      "ask_hit",
      { p_buckets: buckets, p_limits: limits },
    );
    // A counter outage must not take Ask down: fail open, but say so.
    if (limitError) console.error("ask_hit failed", limitError.message);
    else if (allowed === false) return json({ error: "limit" }, 429);
    const baseUrl = (Deno.env.get("AI_BASE_URL") ??
      "https://generativelanguage.googleapis.com/v1beta/openai").replace(
        /\/$/,
        "",
      );
    const model = Deno.env.get("AI_MODEL") ?? "gemma-4-26b-a4b-it";
    // Faster model used when the main one is busy, slow or returns nothing.
    const fallback = Deno.env.get("AI_FALLBACK_MODEL") ??
      "gemini-flash-lite-latest";

    // Stay under the Edge Function's 150 s limit, retries included.
    const deadline = Date.now() + 135_000;
    const call = (m: string, limitMs: number) =>
      fetch(`${baseUrl}/chat/completions`, {
        method: "POST",
        headers: {
          "Authorization": `Bearer ${apiKey}`,
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: JSON.stringify({
          model: m,
          temperature: 0.4,
          top_p: 0.9,
          // Room for the model's hidden thinking plus a short answer.
          max_tokens: weekly ? 4000 : 3600,
          stream: false,
          // Gemma follows one system message much better than several, so
          // rules, app guide and her data go together, and the format is
          // repeated next to the request.
          messages: weekly
            ? [
              {
                role: "system",
                content: `${weeklyPrompt(LANGUAGES[lang])}\n\n${
                  contextBlock(ctx)
                }\n\n${weekBlock(ctx)}`,
              },
              {
                role: "user",
                content:
                  "Write my weekly report: 3 short paragraphs, about 120 words.",
              },
            ]
            : [
              {
                role: "system",
                content: `${systemPrompt(LANGUAGES[lang])}\n\n${
                  contextBlock(ctx)
                }\n\nAnswer in ${LANGUAGES[lang]}, plain text, 70–150 words.`,
              },
              ...history,
              { role: "user", content: question },
            ],
        }),
        signal: AbortSignal.timeout(
          Math.max(5_000, Math.min(limitMs, deadline - Date.now())),
        ),
      });
    // Some models think out loud (<think>, Gemma's <thought>): keep only the
    // final answer. Strip before trimming the length, or a long thought
    // would cut the answer away. An unclosed thought (out of tokens) means
    // there is no answer.
    const extract = (data: unknown): string => {
      const d = data as { choices?: { message?: { content?: unknown } }[] };
      const raw = String(d?.choices?.[0]?.message?.content ?? "")
        .replace(/<(think|thought)>[\s\S]*?<\/\1>/g, "")
        .replace(/<(think|thought)>[\s\S]*$/, "");
      return plain(raw).slice(0, 4000).trim();
    };

    // Gemini's free tier often answers 503 "high demand" or is very slow.
    // Gemma gets a time limit; when it is busy, slow or returns nothing,
    // the faster fallback model answers (twice at most).
    const plan: [string, number][] = [
      [model, weekly ? 75_000 : 50_000],
      [fallback, 35_000],
      [fallback, 35_000],
    ];
    let answer = "";
    let lastStatus = 0;
    for (const [i, [m, limitMs]] of plan.entries()) {
      if (i > 0 && deadline - Date.now() < 15_000) break;
      if (i === 2) await new Promise((r) => setTimeout(r, 2000));
      let res: Response;
      try {
        res = await call(m, limitMs);
      } catch {
        lastStatus = 504;
        continue;
      }
      lastStatus = res.status;
      if (!res.ok) {
        if (![429, 500, 503].includes(res.status)) {
          console.error(
            "provider",
            m,
            res.status,
            (await res.text()).slice(0, 300),
          );
        }
        continue;
      }
      const data = await res.json().catch(() => null);
      answer = extract(data);
      if (answer) break;
      console.error("empty answer", m, data?.choices?.[0]?.finish_reason);
    }
    if (!answer) {
      if (lastStatus === 504) return json({ error: "timeout" }, 504);
      if ([429, 500, 503].includes(lastStatus)) {
        return json({ error: "busy" }, 429);
      }
      return json({ error: "provider" }, 502);
    }
    return json({ answer });
  }),
};
