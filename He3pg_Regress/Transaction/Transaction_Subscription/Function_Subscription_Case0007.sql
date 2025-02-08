-- @testpoint: Regress, Function, Subscription
-- @owner: zhangtao

-- 创建订阅，预期失败：重复的发布
CREATE SUBSCRIPTION testsub CONNECTION 'dbname=doesnotexist' PUBLICATION foo, testpub, foo WITH (connect = false); --fail