-- @testpoint: Regress, Function, Executor_Limit, 游标 FETCH 测试（ORDER BY FETCH FIRST 2 ROWS WITH TIES）
-- @owner: sunhuiying

--step1：创建表 int8_tbl；expect：成功
CREATE TABLE int8_tbl (
                          id bigint,
                          q1 bigint
);

--step2：插入测试数据；expect：成功
INSERT INTO int8_tbl (id, q1) VALUES
                                  (1, 10), (2, 20), (3, 30), (4, 40), (5, 50);

-- 开启事务块
BEGIN;

--step3：创建游标 c5，查询 int8_tbl 表，ORDER BY q1 FETCH FIRST 2 ROWS WITH TIES；expect：成功
DECLARE c5 SCROLL CURSOR FOR SELECT * FROM int8_tbl ORDER BY q1 FETCH FIRST 2 ROWS WITH TIES;

--step4：FETCH ALL IN c5；expect：返回2行数据及WITH TIES的数据
FETCH ALL IN c5;

--step5：FETCH 1 IN c5；expect：返回1行数据
FETCH 1 IN c5;

--step6：FETCH BACKWARD 1 IN c5；expect：返回1行数据
FETCH BACKWARD 1 IN c5;

--step7：FETCH BACKWARD 1 IN c5；expect：返回1行数据
FETCH BACKWARD 1 IN c5;

--step8：FETCH ALL IN c5；expect：返回所有数据
FETCH ALL IN c5;

--step9：FETCH BACKWARD ALL IN c5；expect：返回所有数据
FETCH BACKWARD ALL IN c5;

--step10：FETCH ALL IN c5；expect：返回所有数据
FETCH ALL IN c5;

--step11：FETCH BACKWARD ALL IN c5；expect：返回所有数据
FETCH BACKWARD ALL IN c5;

-- 关闭游标
CLOSE c5;

-- 提交事务
COMMIT;

--step13：清理环境；expect：成功
DROP TABLE IF EXISTS int8_tbl;