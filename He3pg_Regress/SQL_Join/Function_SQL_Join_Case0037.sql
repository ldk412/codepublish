-- @testpoint: Regress, Function, SQL_Join, Bug #3494 的回归测试
-- @owner: sunhuiying 
--step1: 创建临时表 tt5 和 tt6；expect: 成功
CREATE TEMP TABLE tt5 (f1 INT, f2 INT);
CREATE TEMP TABLE tt6 (f1 INT, f2 INT);

--step2: 插入数据；expect: 成功
INSERT INTO tt5 VALUES (1, 10), (1, 11);
INSERT INTO tt6 VALUES (1, 9), (1, 2), (2, 9);

--step3: 执行查询；expect: 返回符合条件的行
SELECT * FROM tt5, tt6 WHERE tt5.f1 = tt6.f1 AND tt5.f1 = tt5.f2 - tt6.f2;

--step4: 清理临时表；expect: 成功
DROP TABLE tt5;
DROP TABLE tt6;