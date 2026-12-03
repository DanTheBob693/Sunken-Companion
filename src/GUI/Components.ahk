; Reusable GUI components

AddAppTitle(GuiObject, Title) {
    GuiObject.SetFont("s14 Bold", "Segoe UI")
    GuiObject.AddText("w300 Center", Title)

    GuiObject.SetFont("s10 Norm", "Segoe UI")
}

AddAppDescription(GuiObject, Description) {
    GuiObject.AddText("w300 Center", Description)
}