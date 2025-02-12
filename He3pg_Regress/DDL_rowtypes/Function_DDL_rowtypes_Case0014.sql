-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
-- 创建临时表 fullname，成功
drop table if exists fullname;
create temp table fullname (first text, last text);

-- 测试 fullname 类型中包含多余字符的情况，预期失败
select '(Joe,Blow) /'::fullname; -- bad
-- ERROR:  malformed record literal: "(Joe,Blow) /"
-- DETAIL:  Junk after right parenthesis.

-- 清理资源
drop table  fullname;