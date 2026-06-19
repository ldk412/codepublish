--  @owner: Lidiankun
-- 创建表arrtest1用于测试数组扩展
CREATE  TABLE arrtest1 (i int[], t text[]);
insert into arrtest1 values(array[1,2,null,4], array['one','two',null,'four']);

-- 查询arrtest1表中的数据
select * from arrtest1;

-- 更新arrtest1表，设置整数数组i和文本数组t的第二个元素
update arrtest1 set i[2] = 22, t[2] = 'twenty-two'
where i[1]=1;

-- 查询arrtest1表中的数据
select * from arrtest1;


