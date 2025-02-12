-- @testpoint: Regress, Function, DDL_Domain
-- @owner: lidiankun

--测试用例1: 创建和删除域。预期结果：成功
--Step1: 创建域
CREATE DOMAIN domaindroptest INT4;
COMMENT ON DOMAIN domaindroptest IS 'About to drop this..';

--Step2: 创建依赖于该域的类型
CREATE DOMAIN dependenttypetest domaindroptest;

--Step3: 尝试删除域（应失败，因为存在依赖）
DROP DOMAIN domaindroptest;

--Step4: 级联删除域
DROP DOMAIN domaindroptest CASCADE;




