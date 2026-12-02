import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:g1455/g1455.dart' as g;
import 'package:share_plus/share_plus.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/data/export/data_export.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// "Export my data": CSV + full JSON through the share sheet.
Future<void> exportMyData(BuildContext rowContext, AppState s) async {
  final box = rowContext.findRenderObject() as RenderBox?;
  final messenger = ScaffoldMessenger.of(rowContext);
  final l = rowContext.l10n;
  if (s.logs.isEmpty && s.periodStarts.isEmpty) {
    messenger.showSnackBar(SnackBar(content: Text(l.setExportEmpty)));
    return;
  }
  try {
    await SharePlus.instance.share(
      ShareParams(
        subject: l.setExportSubject,
        files: [
          XFile.fromData(utf8.encode(buildLogsCsv(s)), mimeType: 'text/csv'),
          XFile.fromData(
            utf8.encode(buildFullJson(s)),
            mimeType: 'application/json',
          ),
        ],
        fileNameOverrides: const ['luma-logs.csv', 'luma-backup.json'],
        // iPad needs an anchor for the share popover.
        sharePositionOrigin: box == null
            ? null
            : box.localToGlobal(Offset.zero) & box.size,
      ),
    );
  } catch (_) {
    messenger.showSnackBar(SnackBar(content: Text(l.setExportFailed)));
  }
}

/// Asks in a glass sheet, then deletes everything and returns to onboarding.
Future<void> confirmDeleteAll(BuildContext context, AppState s) async {
  final ok = await g.showGlassSheet<bool>(
    context: context,
    builder: (c) {
      final l = c.l10n;
      return Material(
        type: MaterialType.transparency,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 6, 22, 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const LumaEmoji('wastebasket', size: 54),
                const SizedBox(height: 10),
                Text(
                  l.setDeleteTitle,
                  textAlign: TextAlign.center,
                  style: AppText.hero.copyWith(fontSize: 22),
                ),
                const SizedBox(height: 8),
                Text(
                  l.setDeleteBody,
                  textAlign: TextAlign.center,
                  style: AppText.body.copyWith(color: settingsBodyColor),
                ),
                const SizedBox(height: 18),
                Semantics(
                  button: true,
                  label: l.setDeleteConfirm,
                  excludeSemantics: true,
                  child: LumaPressable(
                    pressedScale: 0.97,
                    onPressed: () {
                      HapticFeedback.heavyImpact();
                      Navigator.of(c).pop(true);
                    },
                    child: Container(
                      height: 56,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.error,
                        borderRadius: AppRadii.pillBorder,
                      ),
                      child: Text(
                        l.setDeleteConfirm,
                        style: AppText.label.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
                LumaButton.text(
                  label: l.commonCancel,
                  onPressed: () => Navigator.of(c).pop(false),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
  if (ok == true) {
    await s.resetAll();
    if (context.mounted) Navigator.of(context).popUntil((r) => r.isFirst);
  }
}
