-- @testpoint: Regress, Function, DDL_Tsdicts
-- @owner: chaiziqi

-- 测试用例 7：创建 Hunspell 字典（使用 FLAG long 参数），预期成功
CREATE TEXT SEARCH DICTIONARY hunspell_long (
    Template = ispell,
    DictFile = hunspell_sample_long,
    AffFile = hunspell_sample_long
);

