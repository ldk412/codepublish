-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 4：删除不存在的表
-- 预期：失败（表不存在）
DROP TABLE non_existent_table;