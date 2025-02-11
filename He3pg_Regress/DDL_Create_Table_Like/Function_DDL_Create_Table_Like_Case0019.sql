-- @testpoint: Regress, Function, DML_Create_Table_Like
-- @owner: huangwei
-- 测试存储参数冲突，预期失败：column "a" has a storage parameter conflict
CREATE TABLE inh_error2 (LIKE ctlt4 INCLUDING STORAGE) INHERITS (ctlt1);