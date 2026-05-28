function sendcustonmail(actor, name, mid, title, con, itemstr)
   sendmail(name,mid,title,con,itemstr)
end

function getwfbsz(actor, nub)
   return nub/100
end

function subtraction(actor, x,y)
   return x-y
end

function gettime(actor,seconds)
   seconds = tonumber(seconds) or 0
   seconds = math.max(0, seconds)

   -- 计算小时、分钟、秒
   local hours = math.floor(seconds / 3600)
   local minutes = math.floor((seconds % 3600) / 60)
   local secs = math.floor(seconds % 60)

       -- 构建中文字符串
    local parts = {}
    
    if hours > 0 then
        table.insert(parts, hours .. "小时")
    end
    
    if minutes > 0 then
        table.insert(parts, minutes .. "分钟")
    end
    
    if secs > 0 or (#parts == 0) then
        -- 当时间为0秒或没有任何时间单位时，显示秒
        table.insert(parts, secs .. "秒")
    end
    
    return table.concat(parts)
end

function binding(actor, uniqueid)
    local itemObj = getitembymakeindex(username,uniqueid)
        setitemstate(itemObj, 1, 1)
        setitemstate(itemObj, 6, 1)
        setitemstate(itemObj, 8, 1)
        setitemstate(itemObj, 21, 1)
        refreshitem(actor,itemObj)
end

function getplayerflag(actor,username,id)
    return getflagstatus(getplayerbyname(username),1)
end

function luagive(actor,itemname)
    local item = giveitem(actor,itemname,1,0,"")
    release_print(item)
    bagitemintobox(actor, item, 0)
end