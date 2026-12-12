# 1589. Maximum Sum Obtained of Any Permutation（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-sum-obtained-of-any-permutation/)

## 思路

每个位置被请求覆盖的次数固定不变，由重排改变的是"哪个数落在覆盖次数最多的位置"。因此：

1. 差分数组统计每个位置被覆盖次数，再求前缀和；
2. 覆盖次数降序排序，`nums` 也降序排序，逐项相乘累加（取模 1e9+7）。

由排序不等式，这样得到最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n + q)
- 空间：O(n)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
