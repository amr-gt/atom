return {
    version = { script = "1.0", aob = "1.77.0", game = "1.77.0" },

    offsets = {
        force_cup_offset    = 0x320,
        force_frenzy_offset = 0x2D0,
    },

    ["arm64-v8a"] = {
        auto_win = {
            {search = "h E8 5F 5D A9 16 61 40 B9", offset = 4, edit = "h 55 00 80 52"},
            {search = "h E0 5F 40 F9 09 4D 40 BD", offset = 4, edit = "h 0A 90 32 1E"},
        },
        auto_die = {
            {search = "h 45 00 00 54 7F", offset = 0, edit = "h 00 00 80 52 60"},
        },
        force_boss = {
            {search = "h 00 CD 41 BD FD 7B C1 A8 C0 03 5F D6", offset = 0, edit = "h 00 C1 5F BC"},
            {search = "h 00 29 44 BD FD 7B C1 A8 C0 03 5F D6", offset = 0, edit = "h 00 C1 5F BC"},
        },
    },

    x86_64 = {
        auto_win = {
            {search = "h 60 F3 0F 10 40 4C F3 0F 11 44 24 0C 48", offset = 1, edit = "h C7 44 24 0C 00 00 A0 C0 90 90 90"},
            {search = "h 8B 40 60 89 44 24 04", offset = 0, edit = "h 6A 02 8F 44 24 04 90"},
        },
        auto_die = {
            {search = "h 49 89 47 50 48 8B 43 30", offset = 0, edit = "h 90 90 90 90"},
            {search = "h 66 0F 57 C9 0F 2E C8 76 0A", offset = 4, edit = "h 90 90 90"},
            -- {search = "h 76 0A C7 83 54 08", offset = 0, edit = "h 90 90"},
        },
        force_boss = {
            {search = "h F8 F3 0F 10 80 28 04 00 00", offset = 5, edit = "h FC FF FF FF"},
            {search = "h F8 F3 0F 10 80 CC 01 00 00", offset = 5, edit = "h FC FF FF FF"},
        },
    },
}