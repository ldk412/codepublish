-- @testpoint: Regress, Function, DML_Random
-- @owner: huangwei
-- 计算随机选择的行数的平均值
SELECT AVG(random) FROM RANDOM_TBL
HAVING AVG(random) NOT BETWEEN 80 AND 120;

-- 预期结果：
--  avg 
-- -----
-- (0 rows)