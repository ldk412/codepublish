-- @testpoint: Regress, Function, DML_Create_Table_Like
-- @owner: huangwei
-- 测试继承表结构并插入数据，预期成功
CREATE TABLE inhe (ee text, LIKE inhx) INHERITS (ctlb);
INSERT INTO inhe VALUES ('ee-col1', 'ee-col2', DEFAULT, 'ee-col4');
SELECT * FROM inhe; /* Columns aa, bb, xx value NULL, ee */