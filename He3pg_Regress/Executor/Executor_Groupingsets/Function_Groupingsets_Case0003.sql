-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
-- 创建临时表 gstest3，预期成功
DROP TABLE IF EXISTS gstest3;
CREATE TABLE gstest3 (a INTEGER, b INTEGER, c INTEGER, d INTEGER);
\COPY gstest3 FROM STDIN;
1	1	1	1
2	2	2	2
\.
ALTER TABLE gstest3 ADD PRIMARY KEY (a);