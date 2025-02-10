-- @testpoint: Regress, Function, Transaction_Eric
-- @owner: zhongshikang 
-- 执行 Target dispatch 测试，预期成功
CREATE TABLE target_table AS SELECT * FROM small_table LIMIT 0;
INSERT INTO target_table VALUES(1, 1, 1.0, '1');
SELECT * FROM target_table WHERE dkey = 1;
DROP TABLE target_table;