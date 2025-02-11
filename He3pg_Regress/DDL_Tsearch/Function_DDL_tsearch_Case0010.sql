-- @testpoint: Regress, Function, DDL_tsearch
-- @owner: chaiziqi
DROP INDEX IF EXISTS wowidx;

-- 创建 GIN 索引，预期成功
CREATE INDEX wowidx ON test_tsvector USING gin (a);

-- 测试用例 10：使用 GIN 索引进行文本搜索，预期成功
SET enable_seqscan=OFF;

EXPLAIN (costs off) SELECT count(*) FROM test_tsvector WHERE a @@ 'wr|qh';

SELECT count(*) FROM test_tsvector WHERE a @@ 'wr|qh';
-- SELECT count(*) FROM test_tsvector WHERE a @@ 'wr&qh';
-- SELECT count(*) FROM test_tsvector WHERE a @@ 'eq&yt';
-- SELECT count(*) FROM test_tsvector WHERE a @@ 'eq|yt';
-- SELECT count(*) FROM test_tsvector WHERE a @@ '(eq&yt)|(wr&qh)';
-- SELECT count(*) FROM test_tsvector WHERE a @@ '(eq|yt)&(wr|qh)';
-- SELECT count(*) FROM test_tsvector WHERE a @@ 'w:*|q:*';
-- SELECT count(*) FROM test_tsvector WHERE a @@ any ('{wr,qh}');
-- SELECT count(*) FROM test_tsvector WHERE a @@ 'no_such_lexeme';
-- SELECT count(*) FROM test_tsvector WHERE a @@ '!no_such_lexeme';
-- SELECT count(*) FROM test_tsvector WHERE a @@ 'pl <-> yh';
-- SELECT count(*) FROM test_tsvector WHERE a @@ 'yh <-> pl';
-- SELECT count(*) FROM test_tsvector WHERE a @@ 'qe <2> qt';
-- SELECT count(*) FROM test_tsvector WHERE a @@ '!pl <-> yh';
-- SELECT count(*) FROM test_tsvector WHERE a @@ '!pl <-> !yh';
-- SELECT count(*) FROM test_tsvector WHERE a @@ '!yh <-> pl';
-- SELECT count(*) FROM test_tsvector WHERE a @@ '!qe <2> qt';
-- SELECT count(*) FROM test_tsvector WHERE a @@ '!(pl <-> yh)';
-- SELECT count(*) FROM test_tsvector WHERE a @@ '!(yh <-> pl)';
-- SELECT count(*) FROM test_tsvector WHERE a @@ '!(qe <2> qt)';

-- 清理环境，预期成功
RESET enable_seqscan;

DROP INDEX wowidx;