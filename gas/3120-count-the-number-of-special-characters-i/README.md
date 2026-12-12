# 3120. Count the Number of Special Characters I（GAS 版）

[LeetCode](https://leetcode.com/problems/count-the-number-of-special-characters-i/)

## 思路

用两个长度为 26 的集合分别记录出现过的小写和大写字母，最后统计两种形式都出现过的字母数量。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)（两个 26 字节的固定集合）

