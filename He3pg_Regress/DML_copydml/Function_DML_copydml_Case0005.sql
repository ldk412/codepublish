-- @testpoint: Regress, Function, DML_copydml
-- @owner: xuhaixia 
-- 创建规则，预期失败：DO INSTEAD NOTHING 规则不支持 COPY
CREATE RULE qqq AS ON INSERT TO copydml_test DO INSTEAD NOTHING;
COPY (INSERT INTO copydml_test DEFAULT VALUES) TO STDOUT;
ERROR:  DO INSTEAD NOTHING rules are not supported for COPY
DROP RULE qqq ON copydml_test;

-- 创建规则，预期失败：DO ALSO 规则不支持 COPY
CREATE RULE qqq AS ON INSERT TO copydml_test DO ALSO DELETE FROM copydml_test;
COPY (INSERT INTO copydml_test DEFAULT VALUES) TO STDOUT;
ERROR:  DO ALSO rules are not supported for the COPY
DROP RULE qqq ON copydml_test;

-- 创建规则，预期失败：多语句 DO INSTEAD 规则不支持 COPY
CREATE RULE qqq AS ON INSERT TO copydml_test DO INSTEAD (DELETE FROM copydml_test; DELETE FROM copydml_test);
COPY (INSERT INTO copydml_test DEFAULT VALUES) TO STDOUT;
ERROR:  multi-statement DO INSTEAD rules are not supported for COPY
DROP RULE qqq ON copydml_test;

-- 创建规则，预期失败：条件 DO INSTEAD 规则不支持 COPY
CREATE RULE qqq AS ON INSERT TO copydml_test WHERE NEW.t <> 'f' DO INSTEAD DELETE FROM copydml_test;
COPY (INSERT INTO copydml_test DEFAULT VALUES) TO STDOUT;
ERROR:  conditional DO INSTEAD rules are not supported for COPY
DROP RULE qqq ON copydml_test;

-- 创建规则，预期失败：DO INSTEAD NOTHING 规则不支持 COPY
CREATE RULE qqq AS ON UPDATE TO copydml_test DO INSTEAD NOTHING;
COPY (UPDATE copydml_test SET t = 'f') TO STDOUT;
ERROR:  DO INSTEAD NOTHING rules are not supported for COPY
DROP RULE qqq ON copydml_test;

-- 创建规则，预期失败：DO ALSO 规则不支持 COPY
CREATE RULE qqq AS ON UPDATE TO copydml_test DO ALSO DELETE FROM copydml_test;
COPY (UPDATE copydml_test SET t = 'f') TO STDOUT;
ERROR:  DO ALSO rules are not supported for the COPY
DROP RULE qqq ON copydml_test;

-- 创建规则，预期失败：多语句 DO INSTEAD 规则不支持 COPY
CREATE RULE qqq AS ON UPDATE TO copydml_test DO INSTEAD (DELETE FROM copydml_test; DELETE FROM copydml_test);
COPY (UPDATE copydml_test SET t = 'f') TO STDOUT;
ERROR:  multi-statement DO INSTEAD rules are not supported for COPY
DROP RULE qqq ON copydml_test;

-- 创建规则，预期失败：条件 DO INSTEAD 规则不支持 COPY
CREATE RULE qqq AS ON UPDATE TO copydml_test WHERE NEW.t <> 'f' DO INSTEAD DELETE FROM copydml_test;
COPY (UPDATE copydml_test SET t = 'f') TO STDOUT;
ERROR:  conditional DO INSTEAD rules are not supported for COPY
DROP RULE qqq ON copydml_test;

-- 创建规则，预期失败：DO INSTEAD NOTHING 规则不支持 COPY
CREATE RULE qqq AS ON DELETE TO copydml_test DO INSTEAD NOTHING;
COPY (DELETE FROM copydml_test) TO STDOUT;
ERROR:  DO INSTEAD NOTHING rules are not supported for COPY
DROP RULE qqq ON copydml_test;

-- 创建规则，预期失败：DO ALSO 规则不支持 COPY
CREATE RULE qqq AS ON DELETE TO copydml_test DO ALSO INSERT INTO copydml_test DEFAULT VALUES;
COPY (DELETE FROM copydml_test) TO STDOUT;
ERROR:  DO ALSO rules are not supported for the COPY
DROP RULE qqq ON copydml_test;

-- 创建规则，预期失败：多语句 DO INSTEAD 规则不支持 COPY
CREATE RULE qqq AS ON DELETE TO copydml_test DO INSTEAD (INSERT INTO copydml_test DEFAULT VALUES; INSERT INTO copydml_test DEFAULT VALUES);
COPY (DELETE FROM copydml_test) TO STDOUT;
ERROR:  multi-statement DO INSTEAD rules are not supported for COPY
DROP RULE qqq ON copydml_test;

-- 创建规则，预期失败：条件 DO INSTEAD 规则不支持 COPY
CREATE RULE qqq AS ON DELETE TO copydml_test WHERE OLD.t <> 'f' DO INSTEAD INSERT INTO copydml_test DEFAULT VALUES;
COPY (DELETE FROM copydml_test) TO STDOUT;
ERROR:  conditional DO INSTEAD rules are not supported for COPY
DROP RULE qqq ON copydml_test;