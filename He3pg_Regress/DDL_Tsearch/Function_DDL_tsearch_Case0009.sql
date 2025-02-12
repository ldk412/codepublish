-- @testpoint: Regress, Function, DDL_tsearch
-- @owner: chaiziqi
DROP INDEX IF EXISTS wowidx;

-- 创建GiST索引并测试索引扫描，预期成功
create index wowidx on test_tsvector using gist (a);

-- 测试用例9：使用 GiST 索引进行文本搜索（BitmapScan），预期成功
SET enable_indexscan=OFF;
SET enable_bitmapscan=ON;

explain (costs off) SELECT count(*) FROM test_tsvector WHERE a @@ 'wr|qh';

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
RESET enable_indexscan;
RESET enable_bitmapscan;

DROP INDEX wowidx;