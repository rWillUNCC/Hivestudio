print("vscode be like")
local myBaseplate = workspace:WaitForChild("Baseplate")

local function changeTrans()
	myBaseplate.Transparency = 1
end

local function addition(number1, number2)
	return number1 + number2
end

local frownFace = true
if frownFace then
    print("frown")
else
    print("happy")
end

local function loop(count)
    for i = 1, count do
        print(i)
    end
end

