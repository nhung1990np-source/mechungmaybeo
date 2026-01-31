local KEY = 137
local DATA = "pKSptLS0tLSpztvIwKnB3MupxtvAzsDHyMWpysbNzKm0tLS0tIOkpKmhTRhKK/Cp6uFKJOfhqeVKKanq5u3sqc776OCpwfzrqepoMi7oqetoMyjnpanOwGgyJ6nHztzQSgPHoIPl5uro5anZ5ejw7Pv6qbSp7ujk7LPO7P3a7Pv/4OrsoavZ5ejw7Pv6q6CD5ebq6OWp3f7s7Ofa7Pv/4OrsqbSp7ujk7LPO7P3a7Pv/4Orsoavd/uzs59rs+//g6uyroIPl5uro5an55ejw7PuptKnZ5ejw7Pv6p8Xm6ujl2eXo8Oz7g/n74Of9oavO++jgqcH866nF5ujt7O2roIM="

local function xb(a,b)
    local r=0
    for i=0,7 do
        if a%2~=b%2 then r=r+2^i end
        a=math.floor(a/2)
        b=math.floor(b/2)
    end
    return r
end

local function xor(s,k)
    local t={}
    for i=1,#s do
        t[i]=string.char(xb(s:byte(i),k))
    end
    return table.concat(t)
end

local b='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'
local function b64d(data)
    data=data:gsub('[^'..b..'=]','')
    return (data:gsub('.',function(x)
        if x=='=' then return '' end
        local r,f='',(b:find(x)-1)
        for i=6,1,-1 do
            r=r..(f%2^i-f%2^(i-1)>0 and '1' or '0')
        end
        return r
    end):gsub('%d%d%d?%d?%d?%d?%d?%d?',function(x)
        if #x~=8 then return '' end
        local c=0
        for i=1,8 do
            if x:sub(i,i)=='1' then c=c+2^(8-i) end
        end
        return string.char(c)
    end))
end

loadstring(xor(b64d(DATA), KEY))()
