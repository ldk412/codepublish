-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 52：Data-modifying statements in WITH - data-modifying WITH allowed only at the top level（预期失败）

-- Data-modifying statements in WITH - data-modifying WITH allowed only at the top level，预期失败
drop table if exists y;
CREATE TEMPORARY TABLE y (a INTEGER);
SELECT * FROM (
    WITH t AS (UPDATE y SET a=a+1 RETURNING *)
    SELECT * FROM t
) ss;
-- ERROR:  WITH clause containing a data-modifying statement must be at the top level