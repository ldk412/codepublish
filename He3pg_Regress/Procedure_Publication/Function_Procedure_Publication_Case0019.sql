-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 测试分区表的 publication
-- 预期结果：成功
SET client_min_messages = 'ERROR';
CREATE PUBLICATION testpub_forparted;
CREATE PUBLICATION testpub_forparted1;
RESET client_min_messages;
CREATE TABLE testpub_parted1 (LIKE testpub_parted);
ALTER PUBLICATION testpub_forparted1 SET (publish='insert');
-- works despite missing REPLICA IDENTITY, because updates are not replicated
UPDATE testpub_parted1 SET a = 1;
ALTER TABLE testpub_parted ATTACH PARTITION testpub_parted1 FOR VALUES IN (1);
-- only parent is listed as being in publication, not the partition
ALTER PUBLICATION testpub_forparted ADD TABLE testpub_parted;
--\dRp+ testpub_forparted
-- 获取 publication testpub_forparted 的详细信息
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
        p.pubname = 'testpub_forparted';

-- 获取 publication testpub_forparted 所包含的表
SELECT
    pt.schemaname AS "Schema",
    pt.tablename AS "Table"
FROM
    pg_publication_tables pt
WHERE
        pt.pubname = 'testpub_forparted';
--                          Publication testpub_forparted
--          Owner           | All tables | Inserts | Updates | Deletes | Truncates 
-- --------------------------+------------+---------+---------+---------+-----------
--  regress_publication_user | f          | t       | t       | t       | t
-- Tables:
--     "public.testpub_parted"