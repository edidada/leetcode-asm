# 3689. Maximum Total Subarray Value I（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-total-subarray-value-i/)

## 思路

子数组的 value 是 `max - min`，而整个数组的 `max` / `min` 一定是全局极值，所以整体数组的极差不可能被任何子数组超过。题目允许同一子数组重复选取，于是最优解就是「整个数组选 k 次」。

答案即 `(max(nums) - min(nums)) * k`（64 位）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
