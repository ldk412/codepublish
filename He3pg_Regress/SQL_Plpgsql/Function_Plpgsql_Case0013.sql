-- @testpoint: Regress, Function, Plpgsql
-- @owner: zhangtao

-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;
-- 创建表
CREATE TABLE wslot (
                      name 		text,
                      hobby		text
);

-- 创建触发器函数tg_wslot_biu，成功
create function tg_wslot_biu() returns trigger as $$
begin
    if count(*) = 0 from Room where roomno = new.roomno then
        raise exception 'Room % does not exist', new.roomno;
end if;
return new;
end;
$$ language plpgsql;

-- 创建触发器tg_wslot_biu，成功
create trigger tg_wslot_biu before insert or update
                                                 on WSlot for each row execute procedure tg_wslot_biu();


    
-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;