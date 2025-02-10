-- @testpoint: Regress, Function, Enum
-- @owner: zhangtao

-- 设置搜索路径
SET search_path = collate_tests;



-- 创建哈希索引，成功
CREATE INDEX enumtest_hash ON enumtest USING hash (col);

-- 使用哈希索引进行查询，成功
SELECT * FROM enumtest WHERE col = 'orange';

-- 删除哈希索引，成功
DROP INDEX enumtest_hash;

