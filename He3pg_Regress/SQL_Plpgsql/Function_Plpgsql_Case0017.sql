-- @testpoint: Regress, Function, Plpgsql
-- @owner: zhangtao

-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;
-- 创建表
CREATE TABLE system (
                      name 		text,
                      hobby		text
);



-- 创建触发器函数tg_system_au，成功
create function tg_system_au() returns trigger as '
begin
    if new.name != old.name then
        update IFace set sysname = new.name where sysname = old.name;
    end if;
    return new;
end;
' language plpgsql;

-- 创建触发器tg_system_au，成功
create trigger tg_system_au after update
    on System for each row execute procedure tg_system_au();

    
-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;