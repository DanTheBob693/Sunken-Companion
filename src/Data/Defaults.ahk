
; Default application configuration

global AppName := "Sunken Companion"
global AppVersion := "0.1.0"
global AppAuthor := "Daniel Green"

; Application settings
global EnableNotifications := true

InitializeApplication() {
    ShowMainWindow()
}

; Update application settings
UpdateNotificationSetting(value) {
    global EnableNotifications
    EnableNotifications := value
}
