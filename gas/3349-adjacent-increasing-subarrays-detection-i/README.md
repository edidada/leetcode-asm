# 3349. Adjacent Increasing Subarrays Detection I（GAS 版）

[LeetCode](https://leetcode.com/problems/adjacent-increasing-subarrays-detection-i/)

## 思路

扫描数组，维护当前严格递增段的长度 `increasing` 与上一段长度 `prev`。若当前段长度至少为 `2k`，可以在同一段内切出两个相邻的长度 `k` 子数组；若 `prev >= k` 且 `increasing >= k`，则跨越段边界也能得到两个相邻的长度 `k` 子数组。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
