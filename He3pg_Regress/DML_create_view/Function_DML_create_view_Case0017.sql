-- @testpoint: Regress, Function, DML_create_view
-- @owner: xuhaixia 
-- 创建视图 mysecview1，成功
CREATE VIEW mysecview1
       AS SELECT * FROM tbl1 WHERE a = 0;

-- 创建视图 mysecview2，成功（带 security_barrier=true）
CREATE VIEW mysecview2 WITH (security_barrier=true)
       AS SELECT * FROM tbl1 WHERE a > 0;

-- 创建视图 mysecview3，成功（带 security_barrier=false）
CREATE VIEW mysecview3 WITH (security_barrier=false)
       AS SELECT * FROM tbl1 WHERE a < 0;

-- 创建视图 mysecview4，成功（带 security_barrier=true）
CREATE VIEW mysecview4 WITH (security_barrier)
       AS SELECT * FROM tbl1 WHERE a <> 0;

-- 尝试创建视图 mysecview5，失败（无效的布尔值）
-- 预期失败：无效的布尔值参数 "security_barrier": 100
CREATE VIEW mysecview5 WITH (security_barrier=100)
       AS SELECT * FROM tbl1 WHERE a > 100;
ERROR:  invalid value for boolean option "security_barrier": 100

-- 尝试创建视图 mysecview6，失败（无效的选项）
-- 预期失败：未识别的参数 "invalid_option"
CREATE VIEW mysecview6 WITH (invalid_option)
       AS SELECT * FROM tbl1 WHERE a < 100;
ERROR:  unrecognized parameter "invalid_option"