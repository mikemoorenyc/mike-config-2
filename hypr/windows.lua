--FLOAT EVERYTHING
hl.window_rule({
    name="FLOAT EVERYTHING",
    match = {
        class=".*"
    },
    float=true,
    center=true
})

-- Float full screen manual 
hl.window_rule({
    name="OPEN FULL SCREEN",
    size = {1920,1000},
    move = {0,32},
    border_size=0,
    rounding=0,
    match = {
        class='^(firefox|code|heroic|chromium)$'
    }
})


--STEAM
hl.window_rule({
    name="Steam size",
    match = {
        title="Steam",
        class="steam"
    },
    size={1100,700}
})


--HIDDEN WINDOW
hl.window_rule({
    name="HIDDEN WINDOW",
    match= {
        title="hidden"
    },
    float=true, 
    size={"0","0"},
    no_focus=true,
    no_initial_focus=true,
    move={"0","0"},
    opacity=0,
    ["hyprbars:no_bar"]=true
})