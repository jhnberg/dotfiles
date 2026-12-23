--[[
   _   _         __     _____ __  __
  | \ | | ___  __\ \   / /_ _|  \/  |
  |  \| |/ _ \/ _ \ \ / / | || |\/| |
  | |\  |  __/ (_) \ V /  | || |  | |
  |_| \_|\___|\___/ \_/  |___|_|  |_|
    ____ ___  _   _ _____ ___ ____
   / ___/ _ \| \ | |  ___|_ _/ ___|
  | |  | | | |  \| | |_   | | |  _
  | |__| |_| | |\  |  _|  | | |_| |
   \____\___/|_| \_|_|   |___\____|
   _____ _____ _     _____ ____   ____ ___  ____  _____
  |_   _| ____| |   | ____/ ___| / ___/ _ \|  _ \| ____|
    | | |  _| | |   |  _| \___ \| |  | | | | |_) |  _|
    | | | |___| |___| |___ ___) | |__| |_| |  __/| |___
    |_| |_____|_____|_____|____/ \____\___/|_|   |_____|
]]--

local ok, telescope = pcall(require, 'telescope')
if not ok then
    return
end

local themes = require('telescope.themes')

telescope.setup {
    extensions = {
        ['ui-select'] = {
            themes.get_cursor {
                previewer    = false,
                initial_mode = 'normal'
            },
        }
    }
}

telescope.load_extension('ui-select')
