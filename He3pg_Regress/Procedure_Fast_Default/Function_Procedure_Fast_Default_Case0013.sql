-- @testpoint: Regress, Function, Procedure_Fast_Default
-- @owner: huangwei
-- 测试非易变表达式作为默认值，预期成功
CREATE TABLE T(pk INT NOT NULL PRIMARY KEY);
INSERT INTO T VALUES (1);
SELECT set('t');
ALTER TABLE T ADD COLUMN c1 TIMESTAMP DEFAULT now();
SELECT comp();