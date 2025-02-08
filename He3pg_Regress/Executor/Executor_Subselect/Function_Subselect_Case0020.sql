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
SELECT '' AS six, f1 AS "Correlated Field", f3 AS "Second Field"
FROM SUBSELECT_TBL upper
WHERE f3 IN (SELECT upper.f1 + f2 FROM SUBSELECT_TBL
             WHERE f2 = CAST(f3 AS integer));

-- 清理数据
DROP TABLE IF EXISTS SUBSELECT_TBL;

