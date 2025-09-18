-- Simple Garry's Mod Admin Menu Example

-- Only allow admins to open the menu
local function OpenAdminMenu()
    if not LocalPlayer():IsAdmin() then
        chat.AddText(Color(255,0,0), "You are not an admin!")
        return
    end

    local frame = vgui.Create("DFrame")
    frame:SetTitle("Admin Menu")
    frame:SetSize(300, 200)
    frame:Center()
    frame:MakePopup()

    local kickButton = vgui.Create("DButton", frame)
    kickButton:SetText("Kick Player")
    kickButton:SetSize(120, 30)
    kickButton:SetPos(90, 40)
    kickButton.DoClick = function()
        chat.AddText(Color(255,255,0), "Kick function goes here!")
        -- You would add kick logic here
    end

    local banButton = vgui.Create("DButton", frame)
    banButton:SetText("Ban Player")
    banButton:SetSize(120, 30)
    banButton:SetPos(90, 80)
    banButton.DoClick = function()
        chat.AddText(Color(255,0,0), "Ban function goes here!")
        -- You would add ban logic here
    end
end

concommand.Add("open_admin_menu", OpenAdminMenu)
