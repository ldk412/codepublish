-- @testpoint: Regress, Function, DDL_Inherit
-- @owner: lijing3 
--3：验证继承表的更新操作
UPDATE a SET aa='zzzz' WHERE aa='aaaa';
UPDATE ONLY a SET aa='zzzzz' WHERE aa='aaaaa';
UPDATE b SET aa='zzz' WHERE aa='aaa';
UPDATE ONLY b SET aa='zzz' WHERE aa='aaa';
UPDATE a SET aa='zzzzzz' WHERE aa LIKE 'aaa%';

SELECT relname, a.* FROM a, pg_class WHERE a.tableoid = pg_class.oid;
SELECT relname, b.* FROM b, pg_class WHERE b.tableoid = pg_class.oid;
SELECT relname, c.* FROM c, pg_class WHERE c.tableoid = pg_class.oid;
SELECT relname, d.* FROM d, pg_class WHERE d.tableoid = pg_class.oid;
SELECT relname, a.* FROM ONLY a, pg_class WHERE a.tableoid = pg_class.oid;
SELECT relname, b.* FROM ONLY b, pg_class WHERE b.tableoid = pg_class.oid;
SELECT relname, c.* FROM ONLY c, pg_class WHERE c.tableoid = pg_class.oid;
SELECT relname, d.* FROM ONLY d, pg_class WHERE d.tableoid = pg_class.oid;