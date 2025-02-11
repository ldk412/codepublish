-- @testpoint: Regress, Function, DDL_tsearch
-- @owner: chaiziqi

-- 测试用例11：测试测试文本统计ts_stat函数，预期成功
RESET enable_seqscan;
truncate test_tsvector;
INSERT INTO test_tsvector VALUES ('123', 'DFG:1A,2B,6C,10 FGH','1');
SELECT * FROM ts_stat('SELECT a FROM test_tsvector') ORDER BY ndoc DESC, nentry DESC, word LIMIT 10;
SELECT * FROM ts_stat('SELECT a FROM test_tsvector', 'AB') ORDER BY ndoc DESC, nentry DESC, word;

