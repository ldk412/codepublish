-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 9：CREATE OR REPLACE RECURSIVE VIEW（预期成功）

-- CREATE OR REPLACE RECURSIVE VIEW，预期成功
CREATE OR REPLACE RECURSIVE VIEW nums (n) AS
    VALUES (1)
UNION ALL
    SELECT n+1 FROM nums WHERE n < 6;
SELECT * FROM nums;