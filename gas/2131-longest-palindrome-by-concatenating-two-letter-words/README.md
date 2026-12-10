# 2131. Longest Palindrome by Concatenating Two Letter Words（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-palindrome-by-concatenating-two-letter-words/)

## 思路

用 `26 x 26` 的频次表统计所有长度为 2 的单词。

- 对 `a != b` 的词，它与 `(b, a)` 可以成对放在回文两侧，每对贡献 4 个字符；
- 对 `a == b` 的词，每两词贡献 4 个字符，若还剩一个则可以放在回文中心，额外贡献 2 个字符；
- 中心最多只能放一个词。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 比较结果用 cmov 做无分支选择。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(总字符数 + 26²)
- 空间：O(26²)

