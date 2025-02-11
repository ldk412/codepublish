-- @testpoint: Regress, Function, Rangefuncs
-- @owner: zhangtao 
--用例描述：测试表函数与动态列
-- 设置搜索路径
SET search_path = collate_tests;


--创建临时表，成功
create temp table users (userid text, seq int, email text, todrop bool, moredrop int, enabled bool);

--插入数据，成功
insert into users values ('id',1,'email',true,11,true);
insert into users values ('id2',2,'email2',true,12,true);

--删除列，成功
alter table users drop column todrop;

--创建返回用户表的函数，成功
create or replace function get_first_user() returns users as
$$ SELECT * FROM users ORDER BY userid LIMIT 1; $$
language sql stable;

--调用函数，成功
SELECT get_first_user();

--以表的形式调用函数，成功
SELECT * FROM get_first_user();