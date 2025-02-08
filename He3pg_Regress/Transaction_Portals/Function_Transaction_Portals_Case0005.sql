-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建游标，成功
BEGIN;
DECLARE foo9 SCROLL CURSOR FOR SELECT * FROM tenk1 ORDER BY unique2;
DECLARE foo10 SCROLL CURSOR FOR SELECT * FROM tenk2;

-- 滚动获取更多数据，成功
FETCH 9 IN foo9;
FETCH 10 IN foo10;

-- 反向滚动获取更多数据，成功
FETCH BACKWARD 9 IN foo9;
FETCH BACKWARD 10 IN foo10;

-- 关闭游标，成功
CLOSE foo9;
CLOSE foo10;
END;