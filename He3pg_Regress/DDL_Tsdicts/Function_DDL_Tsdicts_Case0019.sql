-- @testpoint: Regress, Function, DDL_Tsdicts
-- @owner: chaiziqi

-- 测试用例 19：创建同义词字典，预期成功
CREATE TEXT SEARCH DICTIONARY synonym_new  (
    TEMPLATE = synonym,
    SYNONYMS = synonym_sample
    );

