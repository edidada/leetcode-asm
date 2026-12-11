# 2351. First Letter to Appear Twice（GAS 版）

[LeetCode](https://leetcode.com/problems/first-letter-to-appear-twice/)

## 思路

用长度 26 的计数数组记录每个小写字母出现次数。从左到右扫描字符串，某个字母的计数第一次变成 2 时立即返回该字母。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)（固定 26 个计数）

