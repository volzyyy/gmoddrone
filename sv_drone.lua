util.AddNetworkString("MyDrone")
print("--- LOADING FRESH SERVER DRONE ---")

hook.Remove("Think", "AddVelocityHover")
local drone = ents.FindByClass("sent_pmx_static_imported")[1]
Phys = drone:GetPhysicsObject()
-- 1. THE HOVER HOOK
hook.Add("Think", "AddVelocityHover", function()
    if not IsValid(drone) then return end
    
    if not IsValid(Phys) then return end

    local gravity_velocity_loss = 600 * FrameTime()
    Phys:AddVelocity(Vector(0, 0, gravity_velocity_loss))
end)
-- 2. THE INPUT CATCHER
net.Receive("MyDrone", function(len, ply)
    local drone = ents.FindByClass("sent_pmx_static_imported")[1]
    if not IsValid(drone) then 
        print("Server got key, but cannot find any drone entity!")
        return 
    end
    if not IsValid(Phys) then return end

    local tt = net.ReadInt(16)
    print("Server successfully caught key code: " .. tt)
    
    if tt == KEY_UP then
        -- This moves it along its local blue axis
        Phys:AddVelocity(ply:EyeAngles():Forward() * 2000)
        print("fdsfsa")
    end
end)
hook.Add("PlayerButtonDown", "DroneKeyControls", function(ply, button)
    -- GMod client hooks sometimes pass nothing for ply, so we get it directly:
    if not IsValid(ply) then return end

    -- Print the raw button ID to console so we can see if GMod is even awake
    if button == KEY_L then
        ply:PrintMessage(HUD_PRINTCENTER, "ROTATION INPUT SENT!")
        hook.Add("Think", "DroneAim", function()

            if not IsValid(ply) then return end
            if not IsValid(Phys) then return end
            local eye = ply:EyeAngles()
            -- Correct the model's bad orientatio
            Phys:SetAngles(Angle(eye.p,eye.y+90,eye.r-90))

end)

        
    end
end)
