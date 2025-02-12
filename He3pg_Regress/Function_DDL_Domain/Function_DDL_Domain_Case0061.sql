-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例61: 测试ALTER DOMAIN .. NOT NULL。预期结果：成功
--Step1: 创建域
CREATE DOMAIN dnotnulltest INTEGER;

--Step2: 创建使用域的表
CREATE TABLE domnotnull (
    col1 dnotnulltest,
    col2 dnotnulltest
);

--Step3: 插入数据
INSERT INTO domnotnull DEFAULT VALUES;

--Step4: 尝试设置NOT NULL约束（应失败，因为表中存在NULL值）
ALTER DOMAIN dnotnulltest SET NOT NULL; -- 失败

--Step5: 更新表中的NULL值
UPDATE domnotnull SET col1 = 5 WHERE domnotnull.col1 is null;
ALTER DOMAIN dnotnulltest SET NOT NULL; -- 失败

--Step6: 更新表中的所有NULL值
UPDATE domnotnull SET col2 = 6 WHERE domnotnull.col2 is null;
--Step7: 设置NOT NULL约束
ALTER DOMAIN dnotnulltest SET NOT NULL;

--Step8: 尝试将col1设置为NULL
UPDATE domnotnull SET col1 = NULL WHERE domnotnull.col1 is null ;
SELECT * FROM domnotnull;

--Step9: 删除NOT NULL约束
ALTER DOMAIN dnotnulltest DROP NOT NULL;

--Step10: 将col1设置为NULL
UPDATE domnotnull SET col1 = NULL WHERE domnotnull.col1 is null;
SELECT * FROM domnotnull;


