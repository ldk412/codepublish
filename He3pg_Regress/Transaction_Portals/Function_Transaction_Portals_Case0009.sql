-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建游标，成功
BEGIN;
DECLARE foo17 SCROLL CURSOR FOR SELECT * FROM tenk1 ORDER BY unique2;
DECLARE foo18 SCROLL CURSOR FOR SELECT * FROM tenk2;

-- 滚动获取更多数据，成功
FETCH 17 IN foo17;
FETCH 18 IN foo18;

-- 反向滚动获取更多数据，成功
FETCH BACKWARD 17 IN foo17;
FETCH BACKWARD 18 IN foo18;

-- 关闭游标，成功
CLOSE foo17;
CLOSE foo18;
END;