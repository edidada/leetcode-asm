# 3627. Maximum Median Sum of Subsequences of Size 3（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-median-sum-of-subsequences-of-size-3/)

## 思路

数组长度保证是 3 的倍数。把数组升序排序后，最优策略是：

- 用最小的 `n/3` 个元素充当每个三元组的最小值；
- 剩余部分从下标 `n/3` 开始，每隔一个取一个元素作为各组的中位数；
- 每个三元组的最大值则取剩余元素中尽可能大的值。

这样得到的中位数之和最大。实现时排序后直接累加 `nums[n/3], nums[n/3+2], ...`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)（原地排序）

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
