if SERVER then return end
print("--- LOADING FRESH CLIENT DRONE ---")
local drone = ents.FindByClass("sent_pmx_static_imported")[1]
Phys = drone:GetPhysicsObject()
local dronev= false
local cx = ScrW() / 2
local cy = ScrH() / 2
hook.Add("Think","ntthing",function()
    if input.IsKeyDown(KEY_P) then
        dronev=true
    end
end)
hook.Add("Think","myownthing",function()
    if input.IsKeyDown(KEY_UP) and dronev then
        local player = LocalPlayer()
        player:PrintMessage(HUD_PRINTCENTER, "FORWARD INPUT SENT!")
        net.Start("MyDrone")
           net.WriteInt(KEY_UP,16)
        net.SendToServer()

    end
    if input.IsKeyDown(KEY_K) and dronev then
        hook.Add("CalcView","sdfa",function( ply, pos, angles, fov )
        view = {
            origin = drone:GetPos(),
            angles = angles,
            fov = fov,
            drawviewer = false
        }
    return view
    end
)  end
    if input.IsKeyDown(KEY_N)and dronev then
        hook.Remove("CalcView","sdfa")
    end
    --if input.IsKeyDown(KEY_L) then
       -- local ang = ply:EyeAngles()

    --end
end)
--------------------Hud overlay--------------------------
hook.Add("HUDPaint", "mypaint", function()
    if dronev then
        surface.SetDrawColor(0, 255, 0, 255) -- Green overlay color

        -- Line 1: Down and Left (Your original line)
        surface.DrawLine(cx, cy, cx - 50, cy + 50)

        -- Line 2: Down and Right
        surface.DrawLine(cx, cy, cx + 50, cy + 50)

        -- Line 3: Up and Left
        surface.DrawLine(cx, cy, cx - 50, cy - 50)

        -- Line 4: Up and Right
        surface.DrawLine(cx, cy, cx + 50, cy - 50)
    end
end)
hook.Add("Think","nttthing",function()
    if input.IsKeyDown(KEY_J) then
        dronev=false
    end
end)

-- 1. TRACK THE KEYS
--[[
hook.Add("PlayerButtonDown", "DroneKeyControls", function(ply, button)
    -- GMod client hooks sometimes pass nothing for ply, so we get it directly:
    if not IsValid(ply) then return end

    -- Print the raw button ID to console so we can see if GMod is even awake
    print("KEY PRESSED IN-GAME: ", button)

    if button == KEY_UP then
        ply:PrintMessage(HUD_PRINTCENTER, "FORWARD INPUT SENT!")
        
        net.Start("MyDrone")
        net.WriteInt(KEY_UP, 16)
        net.SendToServer()
    end
    
    if button == KEY_P then
        ply:PrintMessage(HUD_PRINTCENTER, "ROTATION INPUT SENT!")
        
        net.Start("MyDrone")
            net.WriteInt(KEY_P, 16)
        net.SendToServer()
    end
end)

-- 2. DRAW THE AXES
hook.Add("PostDrawOpaqueRenderables", "DrawDroneAxes", function()
    local drone = ents.FindByClass("sent_pmx_static_imported")[1]
    if not IsValid(drone) then return end

    local pos = drone:GetPos()
    local angles = drone:GetAngles()
    local line_length = 75 -- Made it a bit longer so it's easier to see

    render.DrawLine(pos, pos + angles:Forward() * line_length, Color(255, 0, 0), true)
    render.DrawLine(pos, pos + angles:Right() * line_length, Color(0, 255, 0), true)
    render.DrawLine(pos, pos + angles:Up() * line_length, Color(0, 0, 255), true)
end)
]] 
