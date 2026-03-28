-- Slow down all currently playing sounds
local function slowSounds()
	for _, obj in pairs(game:GetDescendants()) do
		if obj:IsA("Sound") then
			if obj.Playing then
				obj.PlaybackSpeed = 0.5 -- 0.5 = half speed (slower)
			end
		end
	end
end

-- Run once
slowSounds()

-- Keep checking for new sounds that start playing
game.DescendantAdded:Connect(function(obj)
	if obj:IsA("Sound") then
		obj:GetPropertyChangedSignal("Playing"):Connect(function()
			if obj.Playing then
				obj.PlaybackSpeed = 0.5
			end
		end)
	end
end)
