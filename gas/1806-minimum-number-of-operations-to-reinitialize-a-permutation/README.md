# 1806. Minimum Number of Operations to Reinitialize a Permutation（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-operations-to-reinitialize-a-permutation/)

## 思路

从恒等排列出发反复应用置换，统计回到恒等排列所需次数。

## GAS 要点

- 偶数下标映射到 x/2，奇数映射到 n/2+(x-1)/2；每次变换后与恒等排列比较，不等则整表拷回。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * 答案)
- 空间：O(n)
