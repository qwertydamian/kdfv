local tool = Instance.new("Tool")
    tool.Name = "e dance2013" 
    tool.ToolTip = "in the stripped club. straight up \"dance\" . and by \"it\" , haha, well. let's justr say. My dance."
    tool.RequiresHandle = false
    tool.Parent = backpack

    local dance = false
    local track = nil

    local function stopTomfoolery()
        dance = false
        if track then
            track:Stop()
            track = nil
        end
    end

    tool.Equipped:Connect(function() dance = true end)
    tool.Unequipped:Connect(stopTomfoolery)
    humanoid.Died:Connect(stopTomfoolery)

    while task.wait() do
        if not dance then continue end

        local isR15 = r15(speaker)
        if not track then
            local anim = Instance.new("Animation")
            anim.AnimationId = not isR15 and "rbxassetid://161099825" or "rbxassetid://161099825"
            track = humanoid:LoadAnimation(anim)
        end

        track:Play()
        track:AdjustSpeed(isR15 and 0.7 or 0.65)
        track.TimePosition = 0.6
        task.wait(0.1)
        while track and track.TimePosition < (not isR15 and 0.65 or 0.7) do task.wait(0.1) end
        if track then
            track:Stop()
            track = nil
        end
    end
end)
