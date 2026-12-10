# 1624. Largest Substring Between Two Equal Characters（GAS 版）

[LeetCode](https://leetcode.com/problems/largest-substring-between-two-equal-characters/)

## 思路

记录 26 个小写字母首次出现的位置，再次遇到时计算中间长度并取最大。

## GAS 要点

- 首位置表放在栈上 104 字节；用 -1 表示尚未出现。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
