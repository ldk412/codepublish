--  @owner:opentestcase005
--  @date:2020/8/31
--  @testpoint:测试excluded作为保留关键字是否存入pg_get_keywords()系统表
select word from pg_get_keywords() where word ='excluded';