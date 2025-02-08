-- @testpoint: Regress, Function, Create_Am
-- @owner: zhangtao

-- 创建访问方法，成功
CREATE ACCESS METHOD gist2 TYPE INDEX HANDLER gisthandler;