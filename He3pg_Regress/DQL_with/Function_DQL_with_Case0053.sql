-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 54：Data-modifying statements in WITH - check that parser lookahead for WITH doesn't cause any odd behavior（预期成功）

-- Data-modifying statements in WITH - check that parser lookahead for WITH doesn't cause any odd behavior，预期成功
create table foo (with baz);  -- fail, WITH is a reserved word
-- ERROR:  syntax error at or near "with"
create table foo (with ordinality);  -- fail, WITH is a reserved word
-- ERROR:  syntax error at or near "with"
with ordinality as (select 1 as x) select * from ordinality;