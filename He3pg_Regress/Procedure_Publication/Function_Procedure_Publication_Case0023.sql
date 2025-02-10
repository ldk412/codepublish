-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 修改 publication 的 publish 参数
-- 预期结果：成功
ALTER PUBLICATION testpub_forparted SET (publish = 'insert, update, delete, truncate');
--SET polar_publish_via_partition_root = true;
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