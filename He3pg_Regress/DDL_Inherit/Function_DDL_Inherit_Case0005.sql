-- @testpoint: Regress, Function, DDL_Inherit
-- @owner: lijing3 
--5：验证继承表的约束和继承行为
-- Confirm PRIMARY KEY adds NOT NULL constraint to child table
drop table if exists z;
CREATE TEMP TABLE z (b TEXT, PRIMARY KEY(aa, b)) INHERITS (a);
INSERT INTO z VALUES (NULL, 'text'); -- should fail预期失败