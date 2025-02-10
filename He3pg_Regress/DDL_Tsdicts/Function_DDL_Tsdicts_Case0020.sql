-- @testpoint: Regress, Function, DDL_Tsdicts
-- @owner: chaiziqi

-- 测试用例 20：测试同义词字典的词法分析，预期成功
SELECT ts_lexize('synonym', 'PoStGrEs');
SELECT ts_lexize('synonym', 'Gogle');
SELECT ts_lexize('synonym', 'indices');

