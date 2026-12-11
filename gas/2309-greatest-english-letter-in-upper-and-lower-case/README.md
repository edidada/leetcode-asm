# 2309. Greatest English Letter in Upper and Lower Case（GAS 版）

[LeetCode](https://leetcode.com/problems/greatest-english-letter-in-upper-and-lower-case/)

## 思路

用两个 26 位位图分别记录字符串中出现过的大写字母和小写字母。然后从 `Z` 到 `A` 倒序查找，第一个同时出现在两个位图中的字母就是答案。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

