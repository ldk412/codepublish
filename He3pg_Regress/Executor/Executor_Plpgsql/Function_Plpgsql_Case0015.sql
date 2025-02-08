-- @testpoint: Regress, Function, Plpgsql
-- @owner: zhangtao

-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;
-- 创建表
CREATE TABLE pfield (
                      name 		text,
                      hobby		text
);


-- 创建触发器函数tg_pfield_ad，成功
create function tg_pfield_ad() returns trigger as '
    begin
        delete from PSlot where pfname = old.name;
        return old;
    end;
' language plpgsql;

-- 创建触发器tg_pfield_ad，成功
create trigger tg_pfield_ad after delete
    on PField for each row execute procedure tg_pfield_ad();

    
-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;