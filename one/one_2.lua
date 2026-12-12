task = io.open("one.input")
password = 0
dial_state = 50

for line in task:lines() do
    action, number = line:sub(1,1), line:sub(2)

    if dial_state == 0 and action == 'L' then password = password - 1 end
    number = number % 100

    if action == 'L' then
        new_state = dial_state - number
    elseif action == 'R' then
        new_state = dial_state + number
    end

    if new_state % 100 == 0 or new_state < 0 or new_state > 99 then password = password + 1 end

    dial_state = new_state % 100
end
print(password)
