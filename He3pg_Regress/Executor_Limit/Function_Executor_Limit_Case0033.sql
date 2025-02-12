-- @testpoint: Regress, Function, Executor_Limit, FETCH FIRST 2 ROW WITH TIES 和 SKIP LOCKED 不兼容测试
-- @owner: sunhuiying 
--step1：创建表 onek；expect：成功
CREATE TABLE onek (
    thousand int
);

--step2：插入测试数据；expect：成功
INSERT INTO onek (thousand) VALUES
(1), (2), (3), (4), (5);

--step3：查询 onek 表，WHERE thousand < 5，ORDER BY thousand，FETCH FIRST 1 ROW WITH TIES FOR UPDATE SKIP LOCKED；expect：失败
SELECT thousand
	FROM onek WHERE thousand < 5
	ORDER BY thousand FETCH FIRST 1 ROW WITH TIES FOR UPDATE SKIP LOCKED;
-- expect: 失败，报错

--step4：清理环境；expect：成功
DROP TABLE onek;