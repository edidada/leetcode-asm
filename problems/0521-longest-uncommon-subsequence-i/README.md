# 521. Longest Uncommon Subsequence I

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：两串完全相同时不存在非常见子序列，返回 -1；否则较长串整体就是另一串的非常见子序列。
- 复杂度：时间 O(n)，空间 O(1)。

## 测试

- "aba"/"cdc" → 3；"aaa"/"bbb" → 3；"aaa"/"aaa" → -1；"a"/"aa" → 2。