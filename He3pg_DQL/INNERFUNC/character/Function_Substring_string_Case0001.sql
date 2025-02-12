-- @owner: yuchen
-- @testpoint: 函数|| 连接字符串或者字符串和非字符串

select 'mpp@_123'||'db' as result;
select 'value: '||42 as result;
--不支持，合理报错
select 1235||42 as result;
