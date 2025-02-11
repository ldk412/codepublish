-- @testpoint: Regress, Function, DML_create_view
-- @owner: xuhaixia 
-- 替换视图 mysecview1，成功
CREATE OR REPLACE VIEW mysecview1
       AS SELECT * FROM tbl1 WHERE a = 256;

-- 替换视图 mysecview2，成功
CREATE OR REPLACE VIEW mysecview2
       AS SELECT * FROM tbl1 WHERE a > 256;

-- 替换视图 mysecview3，成功（带 security_barrier=true）
CREATE OR REPLACE VIEW mysecview3 WITH (security_barrier=true)
       AS SELECT * FROM tbl1 WHERE a < 256;

-- 替换视图 mysecview4，成功（带 security_barrier=false）
CREATE OR REPLACE VIEW mysecview4 WITH (security_barrier=false)
       AS SELECT * FROM tbl1 WHERE a <> 256;

-- 查询 pg_class 表，检查视图的存储选项，成功
SELECT relname, relkind, reloptions FROM pg_class
       WHERE oid in ('mysecview1'::regclass, 'mysecview2'::regclass,
                     'mysecview3'::regclass, 'mysecview4'::regclass)
       ORDER BY relname;
-- 输出：
--   relname   | relkind |        reloptions        
-- ------------+---------+--------------------------
--  mysecview1 | v       | 
--  mysecview2 | v       | 
--  mysecview3 | v       | {security_barrier=true}
--  mysecview4 | v       | {security_barrier=false}
-- (4 rows)