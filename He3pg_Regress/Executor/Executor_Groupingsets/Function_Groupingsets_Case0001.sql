-- @testpoint: Regress, Function, Groupingsets
-- @owner: lijing3 
-- 创建临时视图 gstest1，预期成功
DROP  VIEW IF EXISTS gstest1;
CREATE  VIEW gstest1(a, b, v)
AS VALUES (1, 1, 10), (1, 1, 11), (1, 2, 12), (1, 2, 13), (1, 3, 14),
           (2, 3, 15),
           (3, 3, 16), (3, 4, 17),
           (4, 1, 18), (4, 1, 19);