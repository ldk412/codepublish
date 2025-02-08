-- @testpoint: Regress, Function, Subscription
-- @owner: zhangtao

-- 创建订阅，成功
CREATE SUBSCRIPTION testsub CONNECTION 'dbname=doesnotexist' PUBLICATION testpub WITH (connect = false);


-- 删除订阅，成功
ALTER SUBSCRIPTION testsub SET (slot_name = NONE);

\dRs

BEGIN;
DROP SUBSCRIPTION testsub;
COMMIT;

DROP SUBSCRIPTION IF EXISTS testsub;



