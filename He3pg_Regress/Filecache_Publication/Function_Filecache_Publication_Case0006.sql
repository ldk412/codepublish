-- @testpoint: Regress, Function, Filecache_Publication
-- @owner: wuxiaofeng 
-- 用例描述 6：修改发布属性
-- 预期结果：成功
ALTER PUBLICATION testpub_default SET (publish = 'insert, update, delete, truncate');
\dRp