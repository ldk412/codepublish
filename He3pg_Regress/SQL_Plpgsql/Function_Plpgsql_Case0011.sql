-- @testpoint: Regress, Function, Plpgsql
-- @owner: zhangtao




-- 创建触发器函数tg_room_au，成功
create function tg_room_au() returns trigger as '
begin
    if new.roomno != old.roomno then
        update WSlot set roomno = new.roomno where roomno = old.roomno;
    end if;
    return new;
end;
' language plpgsql;


    
-- 清理测试环境
DROP function tg_room_au;