-- @testpoint: Regress, Function, Procedure_Fast_Default
-- @owner: huangwei
-- 创建表并插入数据，预期成功
CREATE TABLE m(id OID);
INSERT INTO m VALUES (NULL::OID);