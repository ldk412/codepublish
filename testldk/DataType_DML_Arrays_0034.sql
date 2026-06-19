--  @owner: Lidiankun
-- 更新arrtest1表，扩展整数数组i和文本数组t到第五个元素
update arrtest1 set i[5] = 5, t[5] = 'five'
where i[1] = 1;

-- 查询arrtest1表中的数据
select * from arrtest1;

-- 更新arrtest1表，扩展整数数组i和文本数组t到第八个元素
update arrtest1 set i[8] = 8, t[8] = 'eight'
where i[1] = 1;

-- 查询arrtest1表中的数据
select * from arrtest1;


