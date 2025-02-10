-- @testpoint: Regress, Function, DML_Random
-- @owner: huangwei
-- 创建临时表存储随机选择的行数
CREATE TEMP TABLE RANDOM_TBL (random INT);

-- 插入大约 1/10 的行数
INSERT INTO RANDOM_TBL (random)
SELECT count(*) FROM onek WHERE random() < 1.0/10;

-- 再次插入，统计结果应该不同
INSERT INTO RANDOM_TBL (random)
SELECT count(*) FROM onek WHERE random() < 1.0/10;

-- 再次插入，统计结果应该不同
INSERT INTO RANDOM_TBL (random)
SELECT count(*) FROM onek WHERE random() < 1.0/10;

-- 再次插入，统计结果应该不同
INSERT INTO RANDOM_TBL (random)
SELECT count(*) FROM onek WHERE random() < 1.0/10;

-- 检查统计结果是否不同
SELECT random, count(random) FROM RANDOM_TBL
GROUP BY random HAVING count(random) > 3;

-- 预期结果：
--  random | count 
-- --------+-------
-- (0 rows)