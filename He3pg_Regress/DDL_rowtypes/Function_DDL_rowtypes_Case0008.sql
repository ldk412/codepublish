-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
--检查资源
drop table if exists fullname;
-- 创建临时表 fullname，成功
create temp table fullname (first text, last text);

-- 测试 fullname 类型中包含逗号的字符串，成功
select '(Joe,"Blow,Jr")'::fullname;

-- 清理资源
drop table  fullname;