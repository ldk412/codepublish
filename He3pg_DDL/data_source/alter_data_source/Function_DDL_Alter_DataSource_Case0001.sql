--  @owner:lvweijie
--  @testpoint:修改数据源对象名字,成功修改

-- 创建数据源对象之前先检查是否存在，如果存在则删除
DROP FOREIGN DATA WRAPPER IF EXISTS my_fdw CASCADE;
CREATE FOREIGN DATA WRAPPER my_fdw;

DROP SERVER IF EXISTS ds_test13 CASCADE;
CREATE SERVER ds_test13 FOREIGN DATA WRAPPER my_fdw;

-- 修改数据源对象名字(原数据源名字已存在)
ALTER SERVER ds_test13 RENAME TO new_ds_test13;

-- 修改数据源对象名字(原数据源名字不存在)，合理报错
DROP SERVER IF EXISTS test_ds_test12 CASCADE;
SELECT srvname FROM pg_foreign_server WHERE srvname = 'test_ds_test12';
ALTER SERVER test_ds_test12 RENAME TO test_ds_test13;

-- 删除数据源对象
DROP SERVER new_ds_test13 CASCADE;
DROP FOREIGN DATA WRAPPER my_fdw;