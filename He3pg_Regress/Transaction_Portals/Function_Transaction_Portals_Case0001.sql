-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建游标，成功
BEGIN;
DECLARE foo1 SCROLL CURSOR FOR SELECT * FROM tenk1 ORDER BY unique2;
DECLARE foo2 SCROLL CURSOR FOR SELECT * FROM tenk2;

-- 正向获取数据，成功
FETCH 1 IN foo1;
FETCH 2 IN foo2;

-- 反向获取数据，成功
FETCH BACKWARD 1 IN foo1;
FETCH BACKWARD 2 IN foo2;

-- 关闭游标，成功
CLOSE foo1;
CLOSE foo2;
END;