-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 46：Data-modifying statements in WITH - check merging of outer CTE with CTE in a rule action（预期成功）

-- Data-modifying statements in WITH - check merging of outer CTE with CTE in a rule action，预期成功
drop table if exists bug6051;
CREATE TEMP TABLE bug6051 AS
    select i from generate_series(1,3) as t(i);
SELECT * FROM bug6051;
WITH t1 AS ( DELETE FROM bug6051 RETURNING * )
INSERT INTO bug6051 SELECT * FROM t1;
SELECT * FROM bug6051;