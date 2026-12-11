# 2824. Count Pairs Whose Sum is Less than Target（GAS 版）

[LeetCode](https://leetcode.com/problems/count-pairs-whose-sum-is-less-than-target/)

## 思路

直接枚举所有下标对 `i < j`，若 `nums[i] + nums[j] < target` 则计数器加一。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

