!macro customInstall
  WriteRegStr HKCU "Software\Classes\SystemFileAssociations\.pdf\shell\LitePDF" "" "使用 LitePDF 打开"
  WriteRegStr HKCU "Software\Classes\SystemFileAssociations\.pdf\shell\LitePDF" "MUIVerb" "使用 LitePDF 打开"
  WriteRegStr HKCU "Software\Classes\SystemFileAssociations\.pdf\shell\LitePDF" "Icon" "$INSTDIR\LitePDF.exe,0"
  WriteRegStr HKCU "Software\Classes\SystemFileAssociations\.pdf\shell\LitePDF\command" "" '"$INSTDIR\LitePDF.exe" "%1"'
  WriteRegStr HKCU "Software\Classes\.pdf\shell\LitePDF" "" "使用 LitePDF 打开"
  WriteRegStr HKCU "Software\Classes\.pdf\shell\LitePDF" "MUIVerb" "使用 LitePDF 打开"
  WriteRegStr HKCU "Software\Classes\.pdf\shell\LitePDF" "Icon" "$INSTDIR\LitePDF.exe,0"
  WriteRegStr HKCU "Software\Classes\.pdf\shell\LitePDF\command" "" '"$INSTDIR\LitePDF.exe" "%1"'
  WriteRegStr HKCU "Software\LitePDF\Capabilities" "ApplicationName" "LitePDF"
  WriteRegStr HKCU "Software\LitePDF\Capabilities" "ApplicationDescription" "轻量、专注的多标签 PDF 阅读器"
  WriteRegStr HKCU "Software\LitePDF\Capabilities\FileAssociations" ".pdf" "LitePDF.pdf"
  WriteRegStr HKCU "Software\RegisteredApplications" "LitePDF" "Software\LitePDF\Capabilities"

  ; 静默更新会先卸掉旧快捷方式。这里在文件就位后重新创建，避免桌面图标指向已删除的程序。
  CreateShortCut "$DESKTOP\${SHORTCUT_NAME}.lnk" "$INSTDIR\${APP_EXECUTABLE_FILENAME}" "" "$INSTDIR\${APP_EXECUTABLE_FILENAME}" 0 "" "" "${APP_DESCRIPTION}"
  CreateShortCut "$SMPROGRAMS\${SHORTCUT_NAME}.lnk" "$INSTDIR\${APP_EXECUTABLE_FILENAME}" "" "$INSTDIR\${APP_EXECUTABLE_FILENAME}" 0 "" "" "${APP_DESCRIPTION}"
  System::Call 'Shell32::SHChangeNotify(i 0x8000000, i 0, i 0, i 0)'

  ; 旧版本更新器不会传 --force-run。静默安装完成后再打开一次，用户能看到安装已经结束。
  ${if} ${Silent}
  ${andIfNot} ${isForceRun}
    Exec '"$INSTDIR\${APP_EXECUTABLE_FILENAME}"'
  ${endIf}
!macroend

!macro customUnInstall
  DeleteRegKey HKCU "Software\Classes\SystemFileAssociations\.pdf\shell\LitePDF"
  DeleteRegKey HKCU "Software\Classes\.pdf\shell\LitePDF"
  DeleteRegValue HKCU "Software\RegisteredApplications" "LitePDF"
  DeleteRegKey HKCU "Software\LitePDF"
  DeleteRegKey HKCU "Software\Classes\Applications\LitePDF.exe"
!macroend
