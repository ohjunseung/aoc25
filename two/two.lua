task = io.input("two.input"):read()

duplicate_count = 0

for ids in task:gmatch("[^,]+") do
    for id in ids:gmatch("[^-]+") do if math.floor(#id/2) % 2 == 0 then duplicate_count = duplicate_count + 1 end end
end

print(duplicate_count)
