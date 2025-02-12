-- @testpoint: Regress, Function, DML_create_view
-- @owner: xuhaixia 
-- 创建序列 seq1，成功
CREATE SEQUENCE seq1;

-- 创建临时序列 seq1_temp，成功
CREATE TEMPORARY SEQUENCE seq1_temp;

-- 创建视图 v9，成功
CREATE VIEW v9 AS SELECT seq1.is_called FROM seq1;

-- 创建视图 v13_temp，成功（临时）
CREATE VIEW v13_temp AS SELECT seq1_temp.is_called FROM seq1_temp;
NOTICE:  view "v13_temp" will be a temporary view