-- @testpoint: Regress, Function, DDL_Tsdicts
-- @owner: chaiziqi

-- 测试用例 23：创建不合法的文本搜索字典（标识符加引号），预期失败
-- CREATE TEXT SEARCH DICTIONARY tsdict_case
-- (
--     Template = ispell,
--     "DictFile" = ispell_sample,
--     "AffFile" = ispell_sample
-- );
