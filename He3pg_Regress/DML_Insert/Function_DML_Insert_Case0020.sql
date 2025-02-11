-- @testpoint: Regress, Function, DML_Insert
-- @owner: zhangrongzhen 
-- 测试用例20：创建规则，成功
CREATE RULE irule1 AS ON INSERT TO inserttest2 DO ALSO
  INSERT INTO inserttest (f3.if2[1], f3.if2[2])
  VALUES (new.f1, new.f2);

CREATE RULE irule2 AS ON INSERT TO inserttest2 DO ALSO
  INSERT INTO inserttest (f4[1].if1, f4[1].if2[2])
  VALUES (1, 'fool'), (new.f1, new.f2);

CREATE RULE irule3 AS ON INSERT TO inserttest2 DO ALSO
  INSERT INTO inserttest (f4[1].if1, f4[1].if2[2])
  SELECT new.f1, new.f2;

