# 978. Longest Turbulent Subarray（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-turbulent-subarray/)

## 思路

滑动窗口：记录上一对相邻元素的比较符号，若当前符号与上一位相反则湍流段长度加一，否则重置为 2（相等则重置为 1），全程维护最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
