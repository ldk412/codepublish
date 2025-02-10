-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 验证 publication 的详细信息
-- 预期结果：成功
--\dRp+ testpub_default
-- 获取 publication testpub_default 的详细信息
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
        p.pubname = 'testpub_default';
--                           Publication testpub_default
--          Owner           | All tables | Inserts | Updates | Deletes | Truncates 
-- --------------------------+------------+---------+---------+---------+-----------