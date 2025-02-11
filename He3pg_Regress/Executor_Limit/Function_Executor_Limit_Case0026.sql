-- @testpoint: Regress, Function, Executor_Limit, 创建视图 limit_thousand_v_2
-- @owner: sunhuiying 
--step1：创建表 onek；expect：成功
CREATE TABLE onek (
    thousand int
);

--step2：插入测试数据；expect：成功
INSERT INTO onek (thousand) VALUES
(1), (2), (3), (4), (5);

--step3：创建视图 limit_thousand_v_2；expect：成功
CREATE VIEW limit_thousand_v_2 AS
SELECT thousand FROM onek WHERE thousand < 995
	ORDER BY thousand OFFSET 10 FETCH FIRST 5 ROWS ONLY;

--step4：查看视图结构；expect：成功
\d+ limit_thousand_v_2;

--step5：清理环境；expect：成功
DROP VIEW limit_thousand_v_2;
DROP TABLE onek;