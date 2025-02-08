-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建游标，成功
BEGIN;
DECLARE foo11 SCROLL CURSOR FOR SELECT * FROM tenk1 ORDER BY unique2;
DECLARE foo12 SCROLL CURSOR FOR SELECT * FROM tenk2;

-- 滚动获取更多数据，成功
FETCH 11 IN foo11;
FETCH 12 IN foo12;

-- 反向滚动获取更多数据，成功
FETCH BACKWARD 11 IN foo11;
FETCH BACKWARD 12 IN foo12;

-- 关闭游标，成功
CLOSE foo11;
CLOSE foo12;
END;