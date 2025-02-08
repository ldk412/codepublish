-- @testpoint: Regress, Function, Subselect
-- @owner: zhangwenlin
-- 创建表 SUBSELECT_TBL，成功
DROP TABLE IF EXISTS SUBSELECT_TBL;
DROP TABLE IF EXISTS INT4_TBL;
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


CREATE TABLE INT4_TBL(f1 int4);
INSERT INTO INT4_TBL(f1) VALUES ('   0  ');
INSERT INTO INT4_TBL(f1) VALUES ('123456     ');
INSERT INTO INT4_TBL(f1) VALUES ('    -123456');
-- 测试 EXISTS 简化与 LIMIT，成功
explain (costs off)
select * from int4_tbl o where not exists
                                   (select 1 from int4_tbl i where i.f1=o.f1 limit 1);

-- 清理数据
DROP TABLE IF EXISTS SUBSELECT_TBL;
DROP TABLE IF EXISTS INT4_TBL;

