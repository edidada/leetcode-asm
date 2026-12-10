# 2176. Count Equal and Divisible Pairs in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/count-equal-and-divisible-pairs-in-an-array/)

## 思路

直接枚举所有下标对 `i < j`：若 `nums[i] == nums[j]`，再计算 `i * j` 是否能被 `k` 整除，满足则计数加一。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

