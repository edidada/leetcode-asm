# 3121. Count the Number of Special Characters II（GAS 版）

[LeetCode](https://leetcode.com/problems/count-the-number-of-special-characters-ii/)

## 思路

一个字母是特殊的，当且仅当它同时以小写和大写出现，且最后一次小写出现的位置
早于第一次大写出现的位置。扫描字符串时分别记录这两个位置，最后统计满足条件的字母数。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)（两个长度 26 的数组）

