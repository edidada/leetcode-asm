# 520. Detect Capital

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：统计大写字母个数与首字母是否大写：个数为 0（全小写）、个数等于长度（全大写）、个数为 1 且首字母大写，三者之一即合法。
- 复杂度：时间 O(n)，空间 O(1)。

## 测试

- "USA" → true；"FlaG" → false；"leetcode" → true；"Google" → true；"g" → true；"aaaaA" → false。