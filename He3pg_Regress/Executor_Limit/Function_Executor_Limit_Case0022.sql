-- @testpoint: Regress, Function, Executor_Limit, FETCH FIRST 1 ROW WITH TIES 测试
-- @owner: sunhuiying 
--step1：创建表 onek；expect：成功
CREATE TABLE onek (
    thousand int
);

--step2：插入测试数据；expect：成功
INSERT INTO onek (thousand) VALUES
(1), (2), (3), (4), (5);

--step3：查询 onek 表，WHERE thousand < 5，ORDER BY thousand，FETCH FIRST 1 ROW WITH TIES；expect：返回1行数据及WITH TIES的数据
SELECT thousand
	FROM onek WHERE thousand < 5
	ORDER BY thousand FETCH FIRST 1 ROW WITH TIES;
-- expect: 返回1行数据及WITH TIES的数据

--step4：清理环境；expect：成功
DROP TABLE onek;