-- @testpoint: Regress, Function, Executor_Limit, 游标 FETCH 测试（OFFSET 10）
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

--step3：创建游标 c4，查询 int8_tbl 表，OFFSET 10；expect：成功
DECLARE c4 CURSOR FOR SELECT * FROM int8_tbl OFFSET 10;

--step4：FETCH ALL IN c4；expect：返回所有数据，跳过前10行
FETCH ALL IN c4;

--step5：FETCH 1 IN c4；expect：返回1行数据
FETCH 1 IN c4;

--step6：FETCH BACKWARD 1 IN c4；expect：返回1行数据
FETCH BACKWARD 1 IN c4;

--step7：FETCH BACKWARD ALL IN c4；expect：返回所有数据
FETCH BACKWARD ALL IN c4;

--step8：FETCH BACKWARD 1 IN c4；expect：返回1行数据
FETCH BACKWARD 1 IN c4;

--step9：FETCH ALL IN c4；expect：返回所有数据
FETCH ALL IN c4;

-- 关闭游标
CLOSE c4;

-- 提交事务
COMMIT;

--step11：清理环境；expect：成功
DROP TABLE IF EXISTS int8_tbl;