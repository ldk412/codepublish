-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建游标，成功
BEGIN;
DECLARE foo3 SCROLL CURSOR FOR SELECT * FROM tenk1 ORDER BY unique2;
DECLARE foo4 SCROLL CURSOR FOR SELECT * FROM tenk2;

-- 滚动获取数据，成功
FETCH 3 IN foo3;
FETCH 4 IN foo4;

-- 反向滚动获取数据，成功
FETCH BACKWARD 3 IN foo3;
FETCH BACKWARD 4 IN foo4;

-- 关闭游标，成功
CLOSE foo3;
CLOSE foo4;
END;