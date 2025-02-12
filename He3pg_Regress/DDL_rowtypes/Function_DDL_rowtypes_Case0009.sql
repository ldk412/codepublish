-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
--检查资源
drop table if exists fullname;
-- 创建临时表 fullname，成功
create temp table fullname (first text, last text);

-- 测试 fullname 类型中第二个字段为 NULL 的情况，成功
select '(Joe,)'::fullname;

-- 清理资源
drop table  fullname;