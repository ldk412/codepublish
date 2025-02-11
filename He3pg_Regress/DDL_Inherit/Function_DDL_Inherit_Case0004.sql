-- @testpoint: Regress, Function, DDL_Inherit
-- @owner: lijing3 
--4：验证继承表的更新和删除操作
UPDATE b SET aa='new';

SELECT relname, a.* FROM a, pg_class WHERE a.tableoid = pg_class.oid;
SELECT relname, b.* FROM b, pg_class WHERE b.tableoid = pg_class.oid;
SELECT relname, c.* FROM c, pg_class WHERE c.tableoid = pg_class.oid;
SELECT relname, d.* FROM d, pg_class WHERE d.tableoid = pg_class.oid;
SELECT relname, a.* FROM ONLY a, pg_class WHERE a.tableoid = pg_class.oid;
SELECT relname, b.* FROM ONLY b, pg_class WHERE b.tableoid = pg_class.oid;
SELECT relname, c.* FROM ONLY c, pg_class WHERE c.tableoid = pg_class.oid;
SELECT relname, d.* FROM ONLY d, pg_class WHERE d.tableoid = pg_class.oid;

UPDATE a SET aa='new';

DELETE FROM ONLY c WHERE aa='new';

SELECT relname, a.* FROM a, pg_class WHERE a.tableoid = pg_class.oid;
SELECT relname, b.* FROM b, pg_class WHERE b.tableoid = pg_class.oid;
SELECT relname, c.* FROM c, pg_class WHERE c.tableoid = pg_class.oid;
SELECT relname, d.* FROM d, pg_class WHERE d.tableoid = pg_class.oid;
SELECT relname, a.* FROM ONLY a, pg_class WHERE a.tableoid = pg_class.oid;
SELECT relname, b.* FROM ONLY b, pg_class WHERE b.tableoid = pg_class.oid;
SELECT relname, c.* FROM ONLY c, pg_class WHERE c.tableoid = pg_class.oid;
SELECT relname, d.* FROM ONLY d, pg_class WHERE d.tableoid = pg_class.oid;

DELETE FROM a;

SELECT relname, a.* FROM a, pg_class WHERE a.tableoid = pg_class.oid;
SELECT relname, b.* FROM b, pg_class WHERE b.tableoid = pg_class.oid;
SELECT relname, c.* FROM c, pg_class WHERE c.tableoid = pg_class.oid;
SELECT relname, d.* FROM d, pg_class WHERE d.tableoid = pg_class.oid;
SELECT relname, a.* FROM ONLY a, pg_class WHERE a.tableoid = pg_class.oid;
SELECT relname, b.* FROM ONLY b, pg_class WHERE b.tableoid = pg_class.oid;
SELECT relname, c.* FROM ONLY c, pg_class WHERE c.tableoid = pg_class.oid;
SELECT relname, d.* FROM ONLY d, pg_class WHERE d.tableoid = pg_class.oid;