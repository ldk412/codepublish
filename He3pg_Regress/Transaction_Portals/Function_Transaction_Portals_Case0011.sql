-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建游标，成功
BEGIN;
DECLARE foo21 SCROLL CURSOR FOR SELECT * FROM tenk1 ORDER BY unique2;
DECLARE foo22 SCROLL CURSOR FOR SELECT * FROM tenk2;

-- 滚动获取更多数据，成功
FETCH 21 IN foo21;
FETCH 22 IN foo22;

-- 反向滚动获取更多数据，成功
FETCH BACKWARD 21 IN foo21;
FETCH BACKWARD 22 IN foo22;

-- 关闭游标，成功
CLOSE foo21;
CLOSE foo22;
END;