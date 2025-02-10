-- @testpoint: Regress, Function, DDL_Tsdicts
-- @owner: chaiziqi

-- 测试用例 4：创建 Hunspell 字典（使用 Hunspell 词缀文件），预期成功
CREATE TEXT SEARCH DICTIONARY hunspell (
    Template = ispell,
    DictFile = ispell_sample,
    AffFile = hunspell_sample
);

