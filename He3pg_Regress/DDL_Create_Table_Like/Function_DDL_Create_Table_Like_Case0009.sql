-- @testpoint: Regress, Function, DML_Create_Table_Like
-- @owner: huangwei
-- 验证约束继承的结果，预期成功
SELECT * FROM inhg; /* Two records with three columns in order x=x, xx=text, y=y */