-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建游标，成功
BEGIN;
DECLARE foo7 SCROLL CURSOR FOR SELECT * FROM tenk1 ORDER BY unique2;
DECLARE foo8 SCROLL CURSOR FOR SELECT * FROM tenk2;

-- 滚动获取更多数据，成功
FETCH 7 IN foo7;
FETCH 8 IN foo8;

-- 反向滚动获取更多数据，成功
FETCH BACKWARD 7 IN foo7;
FETCH BACKWARD 8 IN foo8;

-- 关闭游标，成功
CLOSE foo7;
CLOSE foo8;
END;