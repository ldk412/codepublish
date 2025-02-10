-- @testpoint: Regress, Function, DDL_Tsdicts
-- @owner: chaiziqi

-- 测试用例 10：创建 Hunspell 字典（使用 FLAG num 参数），预期成功
CREATE TEXT SEARCH DICTIONARY hunspell_num (
    Template = ispell,
    DictFile = hunspell_sample_num,
    AffFile = hunspell_sample_num
);

