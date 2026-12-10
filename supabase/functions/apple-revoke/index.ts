// Revokes a user's Sign in with Apple tokens before account deletion
// (App Store Review Guideline 5.1.1(v)).
//
// The app sends a fresh authorization code (the user confirms with Apple
// just before deleting). We exchange it for a refresh token, then revoke it.
// Nothing is stored.
//
// Secrets (Supabase › Edge Functions › Secrets), from a key created in
// Certificates, Identifiers & Profiles › Keys with "Sign in with Apple":
//   APPLE_TEAM_ID, APPLE_KEY_ID, APPLE_PRIVATE_KEY (the .p8 text)
// Optional: APPLE_CLIENT_ID (default com.petaly.cycle.tracker).

import "@supabase/functions-js/edge-runtime.d.ts";
import { withSupabase } from "@supabase/server";
import { importPKCS8, SignJWT } from "jose";

const APPLE = "https://appleid.apple.com";

function json(body: unknown, status = 200): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { "Content-Type": "application/json" },
  });
}

async function clientSecret(
  teamId: string,
  keyId: string,
  pem: string,
  clientId: string,
): Promise<string> {
  const key = await importPKCS8(pem.replace(/\\n/g, "\n"), "ES256");
  return await new SignJWT({})
    .setProtectedHeader({ alg: "ES256", kid: keyId })
    .setIssuer(teamId)
    .setIssuedAt()
    .setExpirationTime("5m")
    .setAudience(APPLE)
    .setSubject(clientId)
    .sign(key);
}

async function post(path: string, form: Record<string, string>) {
  return await fetch(`${APPLE}${path}`, {
    method: "POST",
    headers: { "Content-Type": "application/x-www-form-urlencoded" },
    body: new URLSearchParams(form),
  });
}

export default {
  fetch: withSupabase({ auth: ["publishable"] }, async (req) => {
    if (req.method !== "POST") return json({ error: "method" }, 405);
    const teamId = Deno.env.get("APPLE_TEAM_ID") ?? "";
    const keyId = Deno.env.get("APPLE_KEY_ID") ?? "";
    const pem = Deno.env.get("APPLE_PRIVATE_KEY") ?? "";
    const clientId = Deno.env.get("APPLE_CLIENT_ID") ??
      "com.petaly.cycle.tracker";
    if (!teamId || !keyId || !pem) {
      return json({ error: "not_configured" }, 501);
    }

    let code = "";
    try {
      const body = await req.json();
      code = typeof body.code === "string" ? body.code.slice(0, 2000) : "";
    } catch {
      return json({ error: "bad_request" }, 400);
    }
    if (!code) return json({ error: "empty" }, 400);

    try {
      const secret = await clientSecret(teamId, keyId, pem, clientId);
      const tokenRes = await post("/auth/token", {
        client_id: clientId,
        client_secret: secret,
        code,
        grant_type: "authorization_code",
      });
      if (!tokenRes.ok) {
        console.error("apple token", tokenRes.status, await tokenRes.text());
        return json({ error: "token" }, 502);
      }
      const tokens = await tokenRes.json();
      const token = tokens.refresh_token ?? tokens.access_token;
      const hint = tokens.refresh_token ? "refresh_token" : "access_token";
      const revokeRes = await post("/auth/revoke", {
        client_id: clientId,
        client_secret: secret,
        token,
        token_type_hint: hint,
      });
      if (!revokeRes.ok) {
        console.error("apple revoke", revokeRes.status);
        return json({ error: "revoke" }, 502);
      }
      return json({ ok: true });
    } catch (e) {
      console.error("apple revoke failed", e instanceof Error ? e.message : e);
      return json({ error: "failed" }, 500);
    }
  }),
};
