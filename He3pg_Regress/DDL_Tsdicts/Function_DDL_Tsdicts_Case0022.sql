-- @testpoint: Regress, Function, DDL_Tsdicts
-- @owner: chaiziqi

-- 测试用例 24：清理测试环境，预期成功
-- 删除之前创建的 ISpell 字典，预期成功
DROP TEXT SEARCH DICTIONARY IF EXISTS ispell;
-- 删除之前创建的 Hunspell 字典，预期成功
DROP TEXT SEARCH DICTIONARY IF EXISTS hunspell;
-- 删除之前创建的 Hunspell 字典（FLAG long），预期成功
DROP TEXT SEARCH DICTIONARY IF EXISTS hunspell_long;
-- 删除之前创建的 Hunspell 字典（FLAG num），预期成功
DROP TEXT SEARCH DICTIONARY IF EXISTS hunspell_num;
-- 删除之前创建的同义词字典，预期成功
DROP TEXT SEARCH DICTIONARY IF EXISTS synonym_new;