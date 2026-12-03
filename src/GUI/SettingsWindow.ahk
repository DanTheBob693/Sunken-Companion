
; Settings window

ShowSettingsWindow() {
    global AppName, AppVersion, EnableNotifications

    SettingsGui := Gui(, "Sunken Companion - Settings")

    SettingsGui.SetFont("s10", "Segoe UI")

    SettingsGui.AddText("w300", "Application Settings")
    SettingsGui.AddText("w300", "Application: " AppName)
    SettingsGui.AddText("w300", "Version: " AppVersion)

    NotificationsCheckbox := SettingsGui.AddCheckbox(
        "w300",
        "Enable desktop notifications"
    )

    NotificationsCheckbox.Value := EnableNotifications

    NotificationsCheckbox.OnEvent(
        "Click",
        (*) => UpdateNotificationSetting(NotificationsCheckbox.Value)
    )

    CloseButton := SettingsGui.AddButton("w100", "Close")

    CloseButton.OnEvent(
        "Click",
        (*) => SettingsGui.Destroy()
    )

    SettingsGui.Show("w340 h200")
}
