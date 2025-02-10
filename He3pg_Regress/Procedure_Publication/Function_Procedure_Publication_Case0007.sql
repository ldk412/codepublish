-- @testpoint: Regress, Function, Procedure_Publication
-- @owner: huangwei
-- 修改 publication 的 publish 参数
-- 预期结果：成功
ALTER PUBLICATION testpub_default SET (publish = 'insert, update, delete, truncate');
--\dRp
SELECT
    pubname AS "Name",
    pg_get_userbyid(pubowner) AS "Owner",
    puballtables AS "All tables",
    pubinsert AS "Inserts",
    pubupdate AS "Updates",
    pubdelete AS "Deletes",
    pubtruncate AS "Truncates"
FROM
    pg_publication;
--                                         List of publications
--         Name        |          Owner           | All tables | Inserts | Updates | Deletes | Truncates 
-- --------------------+--------------------------+------------+---------+---------+---------+-----------
--  testpib_ins_trunct | regress_publication_user | f          | t       | f       | f       | f
--  testpub_default    | regress_publication_user | f          | t       | t       | t       | t
-- (2 rows)