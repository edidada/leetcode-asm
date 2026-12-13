# 214. Shortest Palindrome

- 思路：求 `s` 的最长回文前缀长度 `k`。构造 `t = s + '#' + reverse(s)`，对其求 KMP 前缀函数，`pi[2n]` 即 `k`。答案 = `reverse(s[k..n-1]) + s`。
- 复杂度：时间 O(n)，空间 O(n)。

## 测试

`aacecaaa → aaacecaaa`、`abcd → dcbabcd`、`a → a`、`aba → aba`、`abab → babab`。