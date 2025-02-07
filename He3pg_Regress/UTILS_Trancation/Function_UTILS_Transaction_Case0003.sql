-- @testpoint: Regress, Function, UTILS_Transaction
-- @owner: wuxiaofeng 
-- 用例描述 3：给不存在的表添加注释信息
-- 预期：失败（表不存在）
COMMENT ON TABLE non_existent_table IS '测试表注释添加失败';