# -*- coding: utf-8 -*-

# 定义文件名的前两个字段以及默认字符中的相关信息
function_name = "Function"
comment_name = "Executor_Triggers"
testpoint_info = f"-- @testpoint: Regress, {function_name}, {comment_name}"
owner_info = "-- @owner: liangjingwen "

# 读取本地的txt文件
file_path = r"D:\工作\海山\豆包拆分结果\triggers.txt"  # 请将此路径替换为实际的txt文件路径
with open(file_path, 'r', encoding='utf-8') as file:
    content = file.read()

# 按测试用例编号分解内容
test_cases = content.split("测试用例")
test_cases = [case for case in test_cases if case.strip()]  # 移除空字符串

# 生成并保存每个测试用例为单独的sql文件
for i, test_case in enumerate(test_cases, start=1):
    # 提取测试用例编号和具体内容
    case_number = str(i).zfill(4)

    # 检查是否有换行符，如果没有则直接使用整个内容
    if "\n" in test_case:
        case_content = test_case.split("\n", 1)[1].strip()
    else:
        case_content = test_case.strip()

    # 生成文件名
    file_name = f"{function_name}_{comment_name}_Case{case_number}.sql"

    # 拼接要写入文件的内容，包含默认字符
    final_content = f"{testpoint_info}\n{owner_info}\n{case_content}"

    # 保存为sql文件
    with open(file_name, 'w', encoding='utf-8') as sql_file:
        sql_file.write(final_content)

    print(f"已生成文件: {file_name}")