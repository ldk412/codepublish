-- @testpoint: Regress, Function, DDL_Tsdicts
-- @owner: chaiziqi

-- 测试用例 3：测试 ISpell 字典的复杂词法分析，预期成功
SELECT ts_lexize('ispell', 'footklubber');
SELECT ts_lexize('ispell', 'footballklubber');
SELECT ts_lexize('ispell', 'ballyklubber');
SELECT ts_lexize('ispell', 'footballyklubber');

