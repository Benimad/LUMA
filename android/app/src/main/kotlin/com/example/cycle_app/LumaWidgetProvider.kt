package com.example.cycle_app

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetProvider
import org.json.JSONObject
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/**
 * Home-screen widget (DESIGN.md 33): today's cycle day, phase and next
 * period. The app writes the texts for the coming days, already translated
 * ("luma_widget"); the widget picks today's entry.
 */
class LumaWidgetProvider : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        val today = SimpleDateFormat("yyyy-MM-dd", Locale.US).format(Date())
        var title = ""
        var subtitle = ""
        var next = ""
        var emoji = ""
        var message = "Petaly"
        widgetData.getString("luma_widget", null)?.let { raw ->
            try {
                val json = JSONObject(raw)
                message = json.optString("empty", message)
                val days = json.optJSONArray("days")
                if (days != null && days.length() > 0) {
                    message = json.optString("stale", message)
                    for (i in 0 until days.length()) {
                        val d = days.getJSONObject(i)
                        if (d.optString("d") == today) {
                            title = d.optString("t")
                            subtitle = d.optString("s")
                            next = d.optString("n")
                            emoji = d.optString("e")
                            break
                        }
                    }
                }
            } catch (_: Exception) {
                // Unreadable data: show the message.
            }
        }
        appWidgetIds.forEach { id ->
            val views = RemoteViews(context.packageName, R.layout.luma_widget).apply {
                val hasDay = title.isNotEmpty()
                setTextViewText(R.id.widget_title, if (hasDay) title else message)
                setTextViewText(R.id.widget_subtitle, subtitle)
                setTextViewText(R.id.widget_next, next)
                setTextViewText(R.id.widget_emoji, emoji)
                setViewVisibility(
                    R.id.widget_subtitle,
                    if (hasDay && subtitle.isNotEmpty()) View.VISIBLE else View.GONE,
                )
                setViewVisibility(
                    R.id.widget_next,
                    if (hasDay && next.isNotEmpty()) View.VISIBLE else View.GONE,
                )
                setViewVisibility(
                    R.id.widget_emoji,
                    if (emoji.isNotEmpty()) View.VISIBLE else View.GONE,
                )
                setOnClickPendingIntent(
                    R.id.widget_root,
                    HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java),
                )
            }
            appWidgetManager.updateAppWidget(id, views)
        }
    }
}
