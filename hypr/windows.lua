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

--- ATTEMPT TO AUTO RESIZE

hl.on("window.open", function(w)
    local m = hl.get_active_monitor()
    local dontchange = "true" 
    local xMove = w.at.x
    local yMove = w.at.y
    local xSize = w.size.x
    local ySize = w.size.y 
    if(w.size.x > m.width)then 
        xSize = 1920
        hl.dispatch(hl.dsp.window.resize({x=1920,y=ySize}))
        dontchange = "false"
    end

    if(w.size.y > 1000) then
        ySize = 1000
        hl.dispatch(hl.dsp.window.resize({x=xSize,y=1000}))
        dontchange = "false"
    end
    -- setPos
    if((w.at.y - 32) < 0) then 
        yMove = 32
        hl.dispatch(hl.dsp.window.move({x=xMove,y=32}))
        dontchange = "false"
    end
    if(w.at.x < 0) then 
        hl.dispatch(hl.dsp.window.move({x=0,y=yMove}))
        dontchange = "false"
    end

    
    if(dontchange == "false") then 
     --   hl.dispatch(hl.dsp.window.move({x=xMove,y=yMove}))
    --    hl.dispatch(hl.dsp.window.resize({x=xSize,y=ySize}))

    end
 

    
end)
--SET TO FLOAT ON MOVE TO DIFFERENT WORKSPACE
hl.on("window.move_to_workspace", function(w)
    hl.dispatch(hl.dsp.window.float({action=true}))
    
 

    
end)
