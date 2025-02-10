-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3
-- 创建临时表 gstest2，预期成功
DROP TABLE IF EXISTS gstest2;
CREATE TABLE gstest2 (a INTEGER, b INTEGER, c INTEGER, d INTEGER,
                           e INTEGER, f INTEGER, g INTEGER, h INTEGER);
\copy gstest2 FROM stdin;
1	1	1	1	1	1	1	1
1	1	1	1	1	1	1	2
1	1	1	1	1	1	2	2
1	1	1	1	1	2	2	2
1	1	1	1	2	2	2	2
1	1	1	2	2	2	2	2
1	1	2	2	2	2	2	2
1	2	2	2	2	2	2	2
2	2	2	2	2	2	2	2
\.