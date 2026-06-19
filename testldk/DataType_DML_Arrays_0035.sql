--  @owner: Lidiankun
-- 更新arrtest1表，扩展整数数组i和文本数组t到第零个元素
update arrtest1 set i[0] = 0, t[0] = 'zero'
where i[1]=1;

-- 查询arrtest1表中的数据
select * from arrtest1;

-- 更新arrtest1表，扩展整数数组i和文本数组t到负第三个元素
update arrtest1 set i[-3] = -3, t[-3] = 'minus-three'
where i[1]=1;

-- 查询arrtest1表中的数据
select * from arrtest1;


