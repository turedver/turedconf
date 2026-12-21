--tured@arch
--MAIN CONFIG FILE
--config is split into modules 

require("./modules/animations")
require("./modules/autostart")
require("./modules/binds")
require("./modules/decorations")
require("./modules/plugins")
require("./modules/rules")

require("./modules/misc/env")
require("./modules/misc/input")
require("./modules/misc/monitors")

--require("./modules/*")
--require("./modules/misc/*")








-- For Noctalia Color templates
require("noctalia").apply_theme()
