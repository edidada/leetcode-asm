# 1800. Maximum Ascending Subarray Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-ascending-subarray-sum/)

## 思路

顺序扫描，累加严格递增的连续段，同时记录最大和。

## GAS 要点

- 出现不递增时把当前和重置为当前元素；每步都比较一次最大值。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
