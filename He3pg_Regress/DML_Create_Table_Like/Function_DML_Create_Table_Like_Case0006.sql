-- @testpoint: Regress, Function, DML_Create_Table_Like
-- @owner: huangwei
-- 测试重复列名，预期失败：column "xx" specified more than once
CREATE TABLE inhf (LIKE inhx, LIKE inhx);