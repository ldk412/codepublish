-- @testpoint: Regress, Function, SQL_Join, 泛化表达式路径测试
-- @owner: sunhuiying

-- step1: 创建临时表 tenk1；expect: 成功
CREATE TEMP TABLE tenk1 (unique1 INT, unique2 INT, thousand INT);

-- step2: 插入测试数据；expect: 成功
INSERT INTO tenk1 (unique1, unique2, thousand) VALUES
                                                   (1, 100, 1000), (2, 200, 2000), (3, 300, 3000);

-- step3: 查询数据；expect: 返回符合条件的行
SELECT count(*) FROM
    tenk1 a WHERE a.unique1 IN
                  (SELECT unique1 FROM tenk1 b JOIN tenk1 c USING (unique1)
                   WHERE b.unique2 = 100
                     AND a.unique2 = c.unique2);

-- step4: 清理临时表；expect: 成功
DROP TABLE tenk1;