local Players = game:GetService("Players")

local function scan(player)
	local character = player.Character
	if not character then return end

	print("===== "..player.Name.." =====")

	for _, obj in ipairs(character:GetDescendants()) do
		if obj:IsA("Tool")
			or obj:IsA("StringValue")
			or obj:IsA("ObjectValue") then

			print(
				obj.ClassName,
				obj:GetFullName(),
				obj.Name,
				obj:IsA("StringValue") and obj.Value or ""
			)
		end
	end
end

for _, player in ipairs(Players:GetPlayers()) do
	if player ~= Players.LocalPlayer then
		scan(player)
	end
end
