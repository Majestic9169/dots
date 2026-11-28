local kanji = { "一", "二", "三", "四", "五", "六", "七", "八", "九", "十" }

-- Create persistent workspaces 1 through 5 (adjust `#kanji` or `5` for how many pills you want)
for i = 1, 4 do
	hl.workspace_rule({
		workspace = tostring(i),
		monitor = MONITOR1,
		persistent = true,
		default_name = kanji[i],
	})
end

for i = 4, 10 do
	hl.workspace_rule({
		workspace = tostring(i),
		monitor = MONITOR1,
		default_name = kanji[i],
	})
end
