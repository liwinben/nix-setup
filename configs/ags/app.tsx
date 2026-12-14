import app from "ags/gtk4/app"
import Calendar from "./widgets/calendar"

app.start({
    instanceName: "desktop",

    main() {
        const calendar = Calendar()

        app.add_window(calendar)

        print("Registered windows:")

        for (const window of app.get_windows()) {
            print(window.get_name())
        }
    },
})
