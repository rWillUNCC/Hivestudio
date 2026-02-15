local DataStoreService = game:GetService("DataStoreService")
local seaMemberList = DataStoreService:GetDataStore("SeaMemberList")

--name of the dictionary
local LIST_KEY = "GlobalIdList"

--function for player ID
local function addPlayerId(playerId: number)
	--pcall
	local success, result = pcall(function()
		--attemps to acc list, then grabs id dict
		return seaMemberList:UpdateAsync(LIST_KEY, function(currentDictionary)
			currentDictionary = currentDictionary or {}

			local key = tostring(playerId)
            
			if currentDictionary[key] then
				warn("Player is already on the dictionary")
				return nil
			end
            
			currentDictionary[key] = {true,0,0}

			return currentDictionary
		end)
	end)

	if not success then
		warn("Failed to add player ID:", result)
	end
	if success then
		warn("Player ID added")
	end
end

local preLoadList = {
	19404653,
	40238096,
	10256047,
	143781547,
	63231504,
	18122422,
	57254793,
	26235794,
	2639971992,
	1574925258,
	1169022008,
	1563764118,
	274774824,
	1124841329,
	3041366922,
	3766480960,
	881363362,
	46814587,
	2310551036,
	208956488,
	423537391,
	17155535,
}

for i = 1, #preLoadList do
	addPlayerId(preLoadList[i])
end


local idDict =  seaMemberList:GetAsync(LIST_KEY)
local Players = game:GetService("Players")

for key in pairs(idDict) do
	print(Players:GetNameFromUserIdAsync(key))
end

