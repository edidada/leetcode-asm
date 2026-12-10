# 1963. Minimum Number of Swaps to Make the String Balanced（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-swaps-to-make-the-string-balanced/)

## 思路

扫描统计未配对右括号造成的最大深度，答案为其加一后除以二。

## GAS 要点

- 每对交换可消除两层不平衡；只需一次扫描。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
