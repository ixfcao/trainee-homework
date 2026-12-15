import json

# 读取 JSON 文件
with open("contacts.json", "r", encoding="utf-8") as f:
    data = json.load(f)

# 拿到联系人列表
contacts = data["contacts"]

# 用字典统计每个部门的人数
count = {}
for person in contacts:
    dept = person["dept"]
    if dept in count:
        count[dept] += 1
    else:
        count[dept] = 1

# 打印结果
for dept, num in count.items():
    print(dept, num)