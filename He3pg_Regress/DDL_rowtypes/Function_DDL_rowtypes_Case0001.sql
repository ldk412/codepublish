-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
--检查资源
drop type if exists complex;
-- 创建复合类型 complex，成功
create type complex as (r float8, i float8);
-- 清理资源
drop type  complex;