task = io.open("one.input")
password = 0
dial_state = 50

for line in task:lines() do
    action, number = line:sub(1,1), line:sub(2)
    print(action, number)
    if action == 'L' then
        dial_state = (dial_state - number)%100;
    elseif action == 'R' then
        dial_state = (dial_state + number)%100;
    end
    if dial_state == 0 then 
        password = password + 1
    end
end
print(password)
