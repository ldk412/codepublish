-- @owner: yuchen
-- @testpoint: NVL 部分场景合理报错

--value1为null，返回value2，否则返回value1，覆盖常用数据类型
SELECT nvl(null,1);
SELECT nvl(null,1::int);
SELECT nvl(null,'test'::varchar);
SELECT nvl(null,'test'::text);
SELECT nvl(1,null);
SELECT nvl(1::int,null);
SELECT nvl('test'::varchar,null);
SELECT nvl('test'::text,null);

--支持的数据类型
SELECT nvl(null,B'10101'::bit(5));
SELECT nvl(null,'false'::boolean);
SELECT nvl(null,inet '0.0.5.0/24'::cidr);
SELECT nvl(null,lseg '(1,2),(3,2)');

--value1value2均为null，合理报错
SELECT nvl(null,null);
SELECT nvl('','');

--多参少参无参，合理报错
SELECT nvl(1,2,3,4,5);
SELECT nvl(1,2,3);
SELECT nvl(null);
SELECT nvl('test');
SELECT nvl();

--清理环境
--no need to clean
