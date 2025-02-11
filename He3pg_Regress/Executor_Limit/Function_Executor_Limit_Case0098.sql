-- @testpoint: Regress, Function, Executor_Limit, FETCH FIRST 2 ROW WITH TIES 和 LIMIT 结合测试（失败）
-- @owner: sunhuiying 
--step1：创建表 onek；expect：成功
CREATE TABLE onek (
    unique1 int,
    unique2 int,
    stringu1 text
);

--step2：插入测试数据；expect：成功
INSERT INTO onek (unique1, unique2, stringu1) VALUES
(51, 1, 'a'), (52, 2, 'b'), (53, 3, 'c'), (54, 4, 'd'), (55, 5, 'e');

--step3；QUERY：查询 onek 表，WHERE unique1 > 50，FETCH FIRST 2 ROW WITH TIES；expect：失败
SELECT ''::text AS two, unique1, unique2, stringu1
	FROM onek WHERE unique1 > 50
	FETCH FIRST 2 ROW WITH TIES;
-- expect: 失败，报错

--step4：清理环境；expect：成功
DROP TABLE onek;