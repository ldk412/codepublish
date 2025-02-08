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
-- 关联的子查询，成功
SELECT '' AS five, f1 AS "Correlated Field"
FROM SUBSELECT_TBL
WHERE (f1, f2) IN (SELECT f2, CAST(f3 AS int4) FROM SUBSELECT_TBL
                   WHERE f3 IS NOT NULL);

-- 清理数据
DROP TABLE IF EXISTS SUBSELECT_TBL;

