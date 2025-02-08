-- @testpoint: Regress, Function, Misc_Functions
-- @owner: lijing3
-- 测试表空间数据库关联
select count(*) > 0 from
  (select pg_tablespace_databases(oid) as pts from pg_tablespace
   where spcname = 'pg_default') pts
  join pg_database db on pts.pts = db.oid; -- 预期结果：true
