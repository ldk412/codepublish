-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例118：检查错误消息是否显示适当的列描述，失败
CREATE TABLE inserttest3 (f1 text DEFAULT 'foo', f2 text DEFAULT 'bar', f3 int);
CREATE ROLE regress_coldesc_role;
GRANT INSERT ON inserttest3 TO regress_coldesc_role;
GRANT INSERT ON brtrigpartcon TO regress_coldesc_role;
REVOKE SELECT ON brtrigpartcon FROM regress_coldesc_role;

SET ROLE regress_coldesc_role;

WITH result AS (INSERT INTO brtrigpartcon VALUES (1, 'hi there') RETURNING 1)
INSERT INTO inserttest3 (f3) SELECT * FROM result;
-- 预期错误：ERROR:  new row for relation "brtrigpartcon1" violates partition constraint
-- DETAIL:  Failing row contains (a, b) = (2, hi there).

RESET ROLE;

