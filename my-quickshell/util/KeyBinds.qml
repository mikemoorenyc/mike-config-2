import Quickshell.Io
import QtQuick
import Quickshell
 import Quickshell.Hyprland
Item{
    id: keybinds
    property var clientList: new Map()
    property int winLength : Hyprland.toplevels.values.length 
    property var winArea
    property int barHeight:32
    property int borderPadding: 0;
    property int borderRadius:2
    property int borderSize:1
    property var minimizeToggleAddress
    onWinLengthChanged: {
        if(clientList.size < 1) return 

        clientList.forEach(function(value,key) {
            if(!Hyprland.toplevels.values.map(l =>l.address).includes(key)) {
           
                clientList.delete(key)
            }
        })
    }
    Process {
        id:minimizeToggler
        running: false 
        command: [ "sh", "-c", "hyprctl clients -j"]
        stdout: StdioCollector {
            onStreamFinished: {
                const client = JSON.parse(this.text).find(c=>c.address == `0x${minimizeToggleAddress}`)
                if(client == undefined) return 
                const minimized = client.tags.includes('minimized')
                const addRemove = minimized?"-":"+"
                const order = minimized?"top":"bottom"
                const winAddr = `address:0x${minimizeToggleAddress}`
                const script = `hyprctl --batch "dispatch `+[
                    `hl.dsp.window.tag({tag='${addRemove}minimized',window='${winAddr}'})`,
                    `hl.dsp.focus({window='${winAddr}'})`,
                    `hl.dsp.window.alter_zorder({mode='${order}',window='${winAddr}'})`
                ].join("; dispatch ")+`"`
                Quickshell.execDetached(['sh','-c',script])
                if(!minimized) {
                    focusLastClient.running = true 
                }
            }
        }
    }
     
    Process {
        id:monitors 
        running: true
        command: [ "sh", "-c", "hyprctl monitors -j"]
        stdout: StdioCollector {
            onStreamFinished: {
                const mC = JSON.parse(this.text)[0]
                
                winArea ={
                    w : mC.width - (mC.reserved[0]+mC.reserved[2] + (borderPadding*2)),
                    h : mC.height - (mC.reserved[1]+mC.reserved[3]+barHeight+(borderPadding*2))
                }
    
                
      
            }
        }
    }
    Process {
        id:focusLastClient
        running:false
        command: [ "sh", "-c", "hyprctl clients -j"]
        stdout: StdioCollector {
            onStreamFinished: {
                const clients = JSON.parse(this.text);

                const last = clients.find(c => parseInt(c.focusHistoryID) === 1) 
             
                if(clients==undefined) return 
                Quickshell.execDetached(['sh','-c',`hyprctl dispatch 'hl.dsp.focus({window="address:${last.address}"})'`])
    
                
      
            }
        }

    }
    Process {
        id: getWindows
        command: [ "sh", "-c", "hyprctl clients -j"]
        running:false
        stdout: StdioCollector {
            onStreamFinished: {
                const clients = JSON.parse(this.text)
                
                const hypr = Hyprland.activeToplevel 
                const data = clients.find(c => c.address.replace("0x","") == hypr.address)
         

                //CHECK IF NOT MAXIMIZED
                if(data.size[0]!== winArea.w||data.size[1]!== winArea.h||data.at[0] !== borderPadding||data.at[1]!==(borderPadding+barHeight)) {
                    console.log("sent")
                    //NOT MAXIMIZED, SAVE CURRENT STATE
                    clientList.set(hypr.address,{
                        maximized:false ,
                        width: data.size[0],
                        height: data.size[1],
                        left: data.at[0],
                        top:data.at[1]
                    })
                    //SET TO FULL SCREEEN
                    const script = 'hyprctl --batch "dispatch '+[
                        `hl.dsp.window.float({action='on'})`,
                        `hl.dsp.window.resize({x=${winArea.w},y=${winArea.h}})`,
                        `hl.dsp.window.move({x=${borderPadding},y=${borderPadding+barHeight}})`,
                        `hl.dsp.window.set_prop({prop='rounding',value=0})`,
                        `hl.dsp.window.set_prop({prop='border_size',value=0})`
                     
                    ].join("; dispatch ")+'"'
                   
       
                    Quickshell.execDetached(["sh","-c",script])
                    return 
                }
                console.log("resize to last value")
                //RETURN TO NOT MAXIMIZED SIZE 
                //DEFAULT SIZING / SMALL IN CENTER
                let resize = {
                    width: 1400,
                    height:800,
                    left: (winArea.w/2) - 700,
                    top: (winArea.h/2) - 400
                }
                //REPLACE WITH SAVED SIZING
                if(clientList.get(hypr.address)) {
                    resize = clientList.get(hypr.address)
                }
                const {left,width,top,height} = resize
                let script = 'hyprctl --batch "dispatch '+([
                    `hl.dsp.window.float({action='on'})`,
                    `hl.dsp.window.resize({x=${width},y=${height}})`,
                    `hl.dsp.window.move({x=${left},y=${top}})`,
                    `hl.dsp.window.set_prop({prop='rounding',value=${borderRadius}})`,
                    `hl.dsp.window.set_prop({prop='border_size',value=${borderSize}})`,
                    `hl.dsp.window.alter_zorder({mode='top'})`
                ].join("; dispatch "))+'"'

                Quickshell.execDetached(["sh","-c",script ])
      
            }
        }


    }
    IpcHandler {
        target: "keybinds"
        function cycleWindows(direction:string) {
            const ac = []
    
            Hyprland.workspaces.values.forEach(w=> {
                w.toplevels.values.forEach(l => {
                    
                    ac.push({
                        isActive: l.activated,
                        level:l
                    })
                })
            })
            const allClients = ac.sort((a,b)=>a.level.wayland.appId.localeCompare(b.level.wayland.appId))

            const activeIndex = allClients.findIndex(t=>t.isActive === true);
            let nextWindow = activeIndex+1
            if(activeIndex === allClients.length - 1) {
                nextWindow = 0
            }
            if(direction == "prev") {
                nextWindow = activeIndex - 1
                if(activeIndex === 0) {
                    nextWindow = allClients.length - 1
                }
            }
           // allClients[nextWindow].level.wayland.activate()
            const addr = allClients[nextWindow].level.address
            ShellContext.focusWindow(addr)
        }
        function toggleMaximized() {
            getWindows.running = true 
        }
        function toggleMinimized(t:string) {
            console.log("clicked")
            const currentLevel = t=="true"?Hyprland.activeToplevel : Hyprland.toplevels.values.find(l=>l.address ==t)
            
            if(!currentLevel) return 
            console.log("mocing")
        
            minimizeToggleAddress = currentLevel.address
            minimizeToggler.running = true 
            /*
            const currentLevel = t=="true"?Hyprland.activeToplevel : Hyprland.toplevels.values.find(l=>l.address ==t)
            
         
            if(!currentLevel) return 
            const workspace = currentLevel.workspace.id
            const currentWorkspace = Hyprland.focusedWorkspace.id

            const addr = currentLevel.address
            const currentaddr = Hyprland.activeToplevel.address 
            if(addr == currentaddr) {
              
                Quickshell.execDetached(['sh','-c',`hyprctl dispatch movetoworkspacesilent 5, address:0x${addr}`])
                  // Hyprland.focusedWorkspace.toplevels.values[0].wayland.activate()
                  focusLastClient.running=true 
                return 
            }
            
        
            if(workspace === 5) {
                
                Quickshell.execDetached(['sh','-c',`hyprctl dispatch movetoworkspace ${currentWorkspace}, address:0x${addr}`])
            }
            currentLevel.wayland.activate()
            
            ShellContext.openWindow=""
            Quickshell.execDetached(['sh','-c','sleep 1 & hyprctl dispatch alterzorder top, address:0x'+currentLevel.address])
            
        */    
        }
      
        
    }
}
