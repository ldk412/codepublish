-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
--检查资源
drop table if exists fullname;
-- 创建临时表 fullname，成功
create temp table fullname (first text, last text);


-- 测试 fullname 类型的行构造，成功
select row('Joe', 'Blow')::fullname, '(Joe,Blow)'::fullname;


-- 清理资源
drop table  fullname;