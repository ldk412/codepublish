-- @testpoint: Regress, Function, Transaction_Portals
-- @owner: wuxiaofeng 
-- 创建游标并获取数据，成功
BEGIN;
DECLARE c1 CURSOR FOR SELECT stringu1 FROM onek WHERE stringu1 = 'DZAAAA';

-- 获取数据，成功
FETCH FROM c1;

-- 删除当前行，成功
DELETE FROM onek WHERE CURRENT OF c1;

-- 检查删除结果，成功
SELECT stringu1 FROM onek WHERE stringu1 = 'DZAAAA';

-- 关闭游标，成功
CLOSE c1;

-- 提交事务，成功
COMMIT;