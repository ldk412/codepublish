-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 创建表和 publication 并验证
-- 预期结果：成功
CREATE TABLE testpub_tbl3 (a int);
CREATE TABLE testpub_tbl3a (b text) INHERITS (testpub_tbl3);
CREATE PUBLICATION testpub3 FOR TABLE testpub_tbl3;
CREATE PUBLICATION testpub4 FOR TABLE ONLY testpub_tbl3;

-- 获取 publication testpub3 的详细信息
SELECT
    p.pubname AS "Name",
    pg_get_userbyid(p.pubowner) AS "Owner",
    p.puballtables AS "All tables",
    p.pubinsert AS "Inserts",
    p.pubupdate AS "Updates",
    p.pubdelete AS "Deletes",
    p.pubtruncate AS "Truncates"
FROM
    pg_publication p
WHERE
        p.pubname = 'testpub3';

-- 获取 publication testpub3 所包含的表
SELECT
    pt.schemaname AS "Schema",
    pt.tablename AS "Table"
FROM
    pg_publication_tables pt
WHERE
        pt.pubname = 'testpub3';

-- 获取 publication testpub4 的详细信息
SELECT
    p.pubname AS "Name",
    pg_get_userbyid(p.pubowner) AS "Owner",
    p.puballtables AS "All tables",
    p.pubinsert AS "Inserts",
    p.pubupdate AS "Updates",
    p.pubdelete AS "Deletes",
    p.pubtruncate AS "Truncates"
FROM
    pg_publication p
WHERE
        p.pubname = 'testpub4';

-- 获取 publication testpub4 所包含的表
SELECT
    pt.schemaname AS "Schema",
    pt.tablename AS "Table"
FROM
    pg_publication_tables pt
WHERE
        pt.pubname = 'testpub4';
--\dRp+ testpub3
--                              Publication testpub3
--          Owner           | All tables | Inserts | Updates | Deletes | Truncates 
-- --------------------------+------------+---------+---------+---------+-----------
--  regress_publication_user | f          | t       | t       | t       | t
-- Tables:
--     "public.testpub_tbl3"
--     "public.testpub_tbl3a"

--\dRp+ testpub4
--                              Publication testpub4
--          Owner           | All tables | Inserts | Updates | Deletes | Truncates 
-- --------------------------+------------+---------+---------+---------+-----------
--  regress_publication_user | f          | t       | t       | t       | t
-- Tables:
--     "public.testpub_tbl3"