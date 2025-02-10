-- @testpoint: Regress, Function, Plpgsql
-- @owner: zhangtao

-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;
-- 创建表
CREATE TABLE pslot (
                      name 		text,
                      hobby		text
);



-- 创建触发器函数tg_pslot_biu，成功
create function tg_pslot_biu() returns trigger as $proc$
declare
pfrec	record;
    ps          alias for new;
begin
select into pfrec * from PField where name = ps.pfname;
if not found then
        raise exception $$Patchfield "%" does not exist$$, ps.pfname;
end if;
return ps;
end;
$proc$ language plpgsql;

-- 创建触发器tg_pslot_biu，成功
create trigger tg_pslot_biu before insert or update
                                                 on PSlot for each row execute procedure tg_pslot_biu();

    
-- 清理测试环境
DROP SCHEMA collate_tests CASCADE;