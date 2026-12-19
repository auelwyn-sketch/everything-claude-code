--!strict
-- Step 0 sync check: proves Rojo syncs the scripts and every pinned library into Studio.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local packages = ReplicatedStorage:WaitForChild("Packages")
local serverPackages = ServerScriptService:WaitForChild("ServerPackages")

local expected: { [Instance]: { string } } = {
	[packages] = { "Signal", "Trove", "Shake", "Iris" },
	[serverPackages] = { "ProfileStore", "Cmdr" },
}

local missing: { string } = {}
for folder, names in expected do
	for _, name in names do
		if folder:FindFirstChild(name) == nil then
			table.insert(missing, folder.Name .. "/" .. name)
		end
	end
end

if #missing == 0 then
	print("[Steal a Relic] Step 0 OK: Rojo sync works and all 6 libraries are present.")
else
	warn("[Steal a Relic] Missing libraries: " .. table.concat(missing, ", "))
end
