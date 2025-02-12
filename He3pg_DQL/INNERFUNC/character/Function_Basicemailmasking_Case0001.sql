-- @owner: yuchen
-- @testpoint: 函数basicemailmasking，不支持，合理报错

--@之前是英文
select basicemailmasking('abcd@gmail.com') as result;
--@之前是数字
select basicemailmasking('1122356@gmail.com') as result;
--@之前为中文
select basicemailmasking('你好@gmail.com') as result;
--@之前为特殊字符
select basicemailmasking('#￥%&&*@gmail.com') as result;
--当文本中含有两个@时
select basicemailmasking('#￥%&&*@gmail.@com') as result;
--当文本中不含@符号时
select basicemailmasking('abcdgmail.com') as result;
drop table if exists test_01;