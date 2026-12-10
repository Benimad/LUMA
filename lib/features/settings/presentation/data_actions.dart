import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/data/export/data_export.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// "Export my data": CSV + full JSON through the share sheet.
Future<void> exportMyData(BuildContext rowContext, AppState s) async {
  final box = rowContext.findRenderObject() as RenderBox?;
  final toaster = LumaToaster.of(rowContext);
  final l = rowContext.l10n;
  if (s.logs.isEmpty && s.periodStarts.isEmpty) {
    toaster.show(l.setExportEmpty, kind: ToastKind.info);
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
        fileNameOverrides: const ['petaly-logs.csv', 'petaly-backup.json'],
        // iPad needs an anchor for the share popover.
        sharePositionOrigin: box == null
            ? null
            : box.localToGlobal(Offset.zero) & box.size,
      ),
    );
  } catch (_) {
    toaster.show(l.setExportFailed, kind: ToastKind.error);
  }
}

/// Asks in the confirm dialog, then deletes everything and returns to onboarding.
Future<void> confirmDeleteAll(BuildContext context, AppState s) async {
  final l = context.l10n;
  final ok = await showLumaConfirm(
    context: context,
    title: l.setDeleteTitle,
    body: l.setDeleteBody,
    action: l.setDeleteConfirm,
    cancel: l.commonCancel,
    destructive: true,
  );
  if (ok) {
    await s.resetAll();
    if (context.mounted) Navigator.of(context).popUntil((r) => r.isFirst);
  }
}
