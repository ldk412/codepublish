-- @testpoint: Regress, Function, DML_Create_Table_Like
-- @owner: huangwei
-- 验证继承表结构的结果，预期成功
SELECT * FROM inhx; /* Empty set since LIKE inherits structure only */
SELECT * FROM ctlb; /* Has ee entry */
SELECT * FROM ctla; /* Has ee entry */