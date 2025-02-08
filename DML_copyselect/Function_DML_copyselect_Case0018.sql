-- @testpoint: Regress, Function, DML_copyselect
-- @owner: xuhaixia 
-- 创建表 test3，成功
CREATE TABLE test3 (c INT);

-- 测试 psql 多命令字符串（带表操作），成功
SELECT 0\; COPY test3 FROM STDIN\; COPY test3 FROM STDIN\; SELECT 1; -- 输出 1
 ?column? 
----------
        1
(1 row)

-- 查询表 test3 数据，成功
SELECT * FROM test3;
-- 输出：
--  c 
-- ---
--  1
--  2
(2 rows)

-- 删除表 test3，成功
DROP TABLE test3;