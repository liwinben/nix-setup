import { Astal, Gtk } from "ags/gtk4"

export default function Calendar() {
    const window = new Astal.Window({
        namespace: "calendar",
        visible: false,
        anchor: Astal.WindowAnchor.TOP,
        layer: Astal.Layer.TOP,
        exclusivity: Astal.Exclusivity.NORMAL,
        marginTop: 8,
    })

    window.set_name("calendar")
    window.add_css_class("popup")

    const calendar = new Gtk.Calendar()

    calendar.set_margin_top(12)
    calendar.set_margin_bottom(12)
    calendar.set_margin_start(12)
    calendar.set_margin_end(12)

    window.set_child(calendar)

    return window
}
