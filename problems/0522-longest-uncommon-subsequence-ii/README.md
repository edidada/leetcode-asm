# 522. Longest Uncommon Subsequence II

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：一个串的「非常见子序列」若存在，其本身（整串）就是最长的；因此只需判断每个串是否为其他任一串的子序列，不是的话用它的长度更新答案，全都不行返回 -1。
- 复杂度：时间 O(n²·L)，空间 O(1)。

## 测试

- `["aba","cdc","eae"]` → 3；`["aaa","aaa","aa"]` → -1；`["aabbcc","aabbcc","cb"]` → 2；`["a","b","c"]` → 1。