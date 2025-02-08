-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建游标，成功
BEGIN;
DECLARE foo13 SCROLL CURSOR FOR SELECT * FROM tenk1 ORDER BY unique2;
DECLARE foo14 SCROLL CURSOR FOR SELECT * FROM tenk2;

-- 滚动获取更多数据，成功
FETCH 13 IN foo13;
FETCH 14 IN foo14;

-- 反向滚动获取更多数据，成功
FETCH BACKWARD 13 IN foo13;
FETCH BACKWARD 14 IN foo14;

-- 关闭游标，成功
CLOSE foo13;
CLOSE foo14;
END;