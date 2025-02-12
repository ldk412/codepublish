-- @testpoint: Regress, Function, Executor_Limit, 创建视图 limit_thousand_v_3（WITH TIES 失败）
-- @owner: sunhuiying 
--step1：创建表 onek；expect：成功
CREATE TABLE onek (
    thousand int
);

--step2：插入测试数据；expect：成功
INSERT INTO onek (thousand) VALUES
(1), (2), (3), (4), (5);

--step3：创建视图 limit_thousand_v_3，FETCH FIRST NULL ROWS WITH TIES；expect：失败
CREATE VIEW limit_thousand_v_3 AS
SELECT thousand FROM onek WHERE thousand < 995
	ORDER BY thousand FETCH FIRST NULL ROWS WITH TIES;
-- expect: 失败，报错

--step4：创建视图 limit_thousand_v_3，FETCH FIRST (NULL+1) ROWS WITH TIES；expect：成功
CREATE VIEW limit_thousand_v_3 AS
SELECT thousand FROM onek WHERE thousand < 995
	ORDER BY thousand FETCH FIRST (NULL+1) ROWS WITH TIES;

--step5：查看视图结构；expect：成功
\d+ limit_thousand_v_3;

--step6：清理环境；expect：成功
DROP VIEW limit_thousand_v_3;
DROP TABLE onek;