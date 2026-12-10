# 1558. Minimum Numbers of Function Calls to Make Target Array（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-numbers-of-function-calls-to-make-target-array/)

## 思路

答案等于所有元素二进制 1 的个数之和，加上最大二进制位数减一（全局翻倍次数）。

## GAS 要点

- 一趟扫描同时累计 popcount 与最大位宽，空数组时不再减一。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log V)
- 空间：O(1)
