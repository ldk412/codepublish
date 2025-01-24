
--  @testpoint: 创建数据库验证大小写
-- @owner: yuchen

--expect:成功
CREATE DATABASE TEST_SENSITIVE;
--expect:失败
CREATE DATABASE test_sensitive;
--expect:成功
drop database TEST_SENSITIVE;
--expect:失败
drop database test_sensitive;
