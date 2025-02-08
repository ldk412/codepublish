-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建游标，成功
BEGIN;
DECLARE foo15 SCROLL CURSOR FOR SELECT * FROM tenk1 ORDER BY unique2;
DECLARE foo16 SCROLL CURSOR FOR SELECT * FROM tenk2;

-- 滚动获取更多数据，成功
FETCH 15 IN foo15;
FETCH 16 IN foo16;

-- 反向滚动获取更多数据，成功
FETCH BACKWARD 15 IN foo15;
FETCH BACKWARD 16 IN foo16;

-- 关闭游标，成功
CLOSE foo15;
CLOSE foo16;
END;