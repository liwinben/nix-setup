import app from "ags/gtk4/app"
import Calendar from "./widgets/calendar"
import css from "./style.css"

app.start({
    instanceName: "desktop",
    css: css,

    main() {
        const calendar = Calendar()

        app.add_window(calendar)
    },
})
