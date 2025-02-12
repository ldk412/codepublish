-- @testpoint: Regress, Function, DDL_object_address
-- @owner:jiamin
-- 前置：检查资源是否存在，如存在则清理资源，预期成功
DROP TEXT SEARCH TEMPLATE  if exists addr_ts_temp;
-- 测试用例：创建文本搜索模板，成功
CREATE TEXT SEARCH TEMPLATE addr_ts_temp (lexize=dsimple_lexize);
--清理资源，成功
DROP TEXT SEARCH TEMPLATE   addr_ts_temp;