-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 8：recursive view（预期成功）

-- recursive view，预期成功
CREATE RECURSIVE VIEW nums (n) AS
    VALUES (1)
UNION ALL
    SELECT n+1 FROM nums WHERE n < 5;
SELECT * FROM nums;