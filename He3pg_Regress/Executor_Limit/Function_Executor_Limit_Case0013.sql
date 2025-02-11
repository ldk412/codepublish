-- @testpoint: Regress, Function, Executor_Limit, 游标 FETCH 测试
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

--step3：创建游标 c1，查询 int8_tbl 表，LIMIT 10；expect：成功
DECLARE c1 SCROLL CURSOR FOR SELECT * FROM int8_tbl LIMIT 10;

--step4：FETCH ALL IN c1；expect：返回10行数据
FETCH ALL IN c1;

--step5：FETCH 1 IN c1；expect：返回1行数据
FETCH 1 IN c1;

--step6：FETCH BACKWARD 1 IN c1；expect：返回1行数据
FETCH BACKWARD 1 IN c1;

--step7：FETCH BACKWARD ALL IN c1；expect：返回所有数据
FETCH BACKWARD ALL IN c1;

--step8：FETCH BACKWARD 1 IN c1；expect：返回1行数据
FETCH BACKWARD 1 IN c1;

--step9：FETCH ALL IN c1；expect：返回所有数据
FETCH ALL IN c1;

-- 关闭游标
CLOSE c1;

-- 提交事务
COMMIT;

--step11：清理环境；expect：成功
DROP TABLE IF EXISTS int8_tbl;