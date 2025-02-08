-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建游标，成功
BEGIN;
DECLARE foo23 SCROLL CURSOR FOR SELECT * FROM tenk1 ORDER BY unique2;

-- 滚动获取更多数据，成功
FETCH 23 IN foo23;

-- 反向滚动获取更多数据，成功
FETCH BACKWARD 23 IN foo23;

-- 关闭游标，成功
CLOSE foo23;
END;