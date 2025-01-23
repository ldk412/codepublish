-- @testpoint: 建立二进制强制转换成功
-- @owner: fanfada

--step1:建立二进制强转关系;expect:创建成功
drop cast if exists (abstime as reltime) cascade;
create cast (abstime as reltime) without function as implicit;


--step2:显式调用二进制强转关系;expect:调用成功
select cast(abstime '2022-05-13 16:05:05+08' as reltime);

--step3:清理环境;expect:清理成功
drop cast if exists (abstime as reltime) cascade;
