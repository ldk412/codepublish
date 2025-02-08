-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin
-- 创建表 SUBSELECT_TBL，成功
DROP TABLE IF EXISTS SUBSELECT_TBL;
CREATE TABLE SUBSELECT_TBL (
                               f1 integer,
                               f2 integer,
                               f3 float
);
-- 插入数据到表 SUBSELECT_TBL，成功
INSERT INTO SUBSELECT_TBL VALUES (1, 2, 3);
INSERT INTO SUBSELECT_TBL VALUES (2, 3, 4);
INSERT INTO SUBSELECT_TBL VALUES (3, 4, 5);
INSERT INTO SUBSELECT_TBL VALUES (1, 1, 1);
INSERT INTO SUBSELECT_TBL VALUES (2, 2, 2);
INSERT INTO SUBSELECT_TBL VALUES (3, 3, 3);
INSERT INTO SUBSELECT_TBL VALUES (6, 7, 8);
INSERT INTO SUBSELECT_TBL VALUES (8, 9, NULL);
-- 使用现有表进行测试，成功
SELECT '' AS eight, ss.f1 AS "Correlated Field", ss.f3 AS "Second Field"
FROM SUBSELECT_TBL ss
WHERE f1 NOT IN (SELECT f1+1 FROM INT4_TBL
                 WHERE f1 != ss.f1 AND f1 < 2147483647);

-- 清理数据
DROP TABLE IF EXISTS SUBSELECT_TBL;

