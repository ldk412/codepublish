--  @owner: Lidiankun
--删除arrtest 表中c列为空数组的记录的e列的第三个元素
UPDATE arrtest
SET e = array_remove(e, e[2])
WHERE arrtest.c = '{}';