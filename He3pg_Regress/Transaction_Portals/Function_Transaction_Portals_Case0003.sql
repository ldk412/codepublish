-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建游标，成功
BEGIN;
DECLARE foo5 SCROLL CURSOR FOR SELECT * FROM tenk1 ORDER BY unique2;
DECLARE foo6 SCROLL CURSOR FOR SELECT * FROM tenk2;

-- 滚动获取更多数据，成功
FETCH 5 IN foo5;
FETCH 6 IN foo6;

-- 反向滚动获取更多数据，成功
FETCH BACKWARD 5 IN foo5;
FETCH BACKWARD 6 IN foo6;

-- 关闭游标，成功
CLOSE foo5;
CLOSE foo6;
END;