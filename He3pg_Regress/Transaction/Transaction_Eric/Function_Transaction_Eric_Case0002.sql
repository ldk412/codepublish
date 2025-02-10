-- @testpoint: Regress, Function, Transaction_Eric
-- @owner: zhongshikang 
-- 创建表并插入数据，预期成功
CREATE TABLE small_table(dkey INT, jkey INT, rval REAL, tval TEXT default 'abcdefghijklmnopqrstuvwxyz');
INSERT INTO small_table (dkey, jkey, rval) VALUES (generate_series(1, 500), generate_series(501, 1000), sqrt(generate_series(501, 1000)));