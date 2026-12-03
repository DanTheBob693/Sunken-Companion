; Main application window

ShowMainWindow() {
    global AppName, AppVersion

    MainGui := Gui(, AppName " v" AppVersion)

    MainGui.SetFont("s10", "Segoe UI")

    AddAppTitle(MainGui, "Sunken Companion")

    AddAppDescription(
        MainGui,
        "Fishing companion and session tracker."
    )

    MainGui.AddText("w300 Center", " ")

    SettingsButton := MainGui.AddButton("w120", "Settings")

    SettingsButton.OnEvent(
        "Click",
        (*) => ShowSettingsWindow()
    )

    MainGui.Show("w340 h200")
}