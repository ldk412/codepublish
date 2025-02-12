-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 24：Another reverse-listing example - CREATE VIEW sums_1_100（预期成功）

-- Another reverse-listing example - CREATE VIEW sums_1_100，预期成功
drop view if exists sums_1_100;
CREATE VIEW sums_1_100 AS
WITH RECURSIVE t(n) AS (
    VALUES (1)
UNION ALL
    SELECT n+1 FROM t WHERE n < 100
)
SELECT sum(n) FROM t;
\d+ sums_1_100