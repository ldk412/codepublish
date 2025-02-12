-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
-- 创建临时表 fullname，成功
drop table if exists fullname;
create temp table fullname (first text, last text);

-- 测试 fullname 类型中格式错误的情况，预期失败
select '[]'::fullname; -- bad
-- ERROR:  malformed record literal: "[]"
-- DETAIL:  Missing left parenthesis.

-- 清理资源
drop table  fullname;