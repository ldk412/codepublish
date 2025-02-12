-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
-- 创建临时表 fullname，成功
drop table if exists fullname;
create temp table fullname (first text, last text);

-- 测试 fullname 类型中包含多余空格的情况，成功
select ' (Joe,Blow)  '::fullname;

-- 清理资源
drop table  fullname;