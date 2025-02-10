-- @testpoint: Regress, Function, DQL_Select_Distinct
-- @owner: zhangrongzhen 
-- 测试用例9：测试 IS DISTINCT FROM 的基本用法，验证列值与常量是否不同，成功
-- 创建disttable表并插入数据
DROP TABLE IF EXISTS  disttable;
CREATE TEMP TABLE disttable (f1 integer);
INSERT INTO DISTTABLE VALUES(1);
INSERT INTO DISTTABLE VALUES(2);
INSERT INTO DISTTABLE VALUES(3);
INSERT INTO DISTTABLE VALUES(NULL);

SELECT f1, f1 IS DISTINCT FROM 2 AS "not 2" FROM disttable;
-- 预期结果：
--  f1 | not 2 
-- ----+-------
--   1 | t
--   2 | f
--   3 | t
--     | t

