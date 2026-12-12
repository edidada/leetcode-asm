# 918. Maximum Sum Circular Subarray（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-sum-circular-subarray/)

## 思路

环形数组的最大子段要么不跨越边界（普通 Kadane 最大子段和），要么跨越边界（等于总和减去中间的最小连续子段）。两者取大；若全部为负数则只取前者。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
