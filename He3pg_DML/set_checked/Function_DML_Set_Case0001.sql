-- @testpoint: 依次设置时区为local、default，timezone参数值不变 合理报错
-- @owner: yuchen

--设置时区为local
set session time zone local;
--查看时区为PRC，但yat自动化显示Asia/Shanghai
show time zone;
--设置时区为default
set  time zone default;
--查看时区，默认PRC，但yat自动化显示Asia/Shanghai
show time zone;

--设置时区为local,default，合理报错
 set time zone local, default;

 --设置时区是defaults，合理报错
 set time zone defaults;
