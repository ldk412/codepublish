-- @testpoint: Regress, Function, DDL_Tsdicts
-- @owner: chaiziqi

-- 测试用例 1：创建 ISpell 字典，预期成功
CREATE TEXT SEARCH DICTIONARY ispell (
    Template = ispell,
    DictFile = ispell_sample,
    AffFile = ispell_sample
);

