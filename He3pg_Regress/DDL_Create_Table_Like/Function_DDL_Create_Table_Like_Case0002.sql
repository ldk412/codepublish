-- @testpoint: Regress, Function, DML_Create_Table_Like
-- @owner: huangwei
-- 测试双重继承，确保默认值不被包含，除非指定了 INCLUDING DEFAULTS，预期成功
CREATE TABLE ctla (aa TEXT);
CREATE TABLE ctlb (bb TEXT) INHERITS (ctla);