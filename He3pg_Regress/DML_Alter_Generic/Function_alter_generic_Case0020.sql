-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 重命名转换，预期失败（名称冲突）
ALTER CONVERSION alt_conv1 RENAME TO alt_conv2;  -- failed (name conflict)