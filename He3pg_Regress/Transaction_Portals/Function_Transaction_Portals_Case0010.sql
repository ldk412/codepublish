-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建游标，成功
BEGIN;
DECLARE foo19 SCROLL CURSOR FOR SELECT * FROM tenk1 ORDER BY unique2;
DECLARE foo20 SCROLL CURSOR FOR SELECT * FROM tenk2;

-- 滚动获取更多数据，成功
FETCH 19 IN foo19;
FETCH 20 IN foo20;

-- 反向滚动获取更多数据，成功
FETCH BACKWARD 19 IN foo19;
FETCH BACKWARD 20 IN foo20;

-- 关闭游标，成功
CLOSE foo19;
CLOSE foo20;
END;