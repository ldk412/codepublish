-- @testpoint: Regress, Function, Storage_Foreign_Key
-- @owner: liangjingwen 
-- 创建表并添加多列外键约束，使用 MATCH SIMPLE 和设置默认值更新/设置 NULL 删除，预期成功
CREATE TABLE PKTABLE ( ptest1 int, ptest2 int, ptest3 int, ptest4 text, PRIMARY KEY(ptest1, ptest2, ptest3) );
CREATE TABLE FKTABLE ( ftest1 int DEFAULT 0, ftest2 int DEFAULT -1, ftest3 int DEFAULT -2, ftest4 int, CONSTRAINT constrname3
                       FOREIGN KEY(ftest1, ftest2, ftest3) REFERENCES PKTABLE
                       ON DELETE SET NULL ON UPDATE SET DEFAULT);