# 2789. Largest Element in an Array after Merge Operations（GAS 版）

[LeetCode](https://leetcode.com/problems/largest-element-in-an-array-after-merge-operations/)

## 思路

合并只能把左边较小的元素并到右边较大的元素上，且合并后结果仍在右侧。

从右向左扫描，维护后缀可合并出的最大值 `cur`：若 `nums[i] <= cur` 就 `cur += nums[i]`，否则改为 `cur = nums[i]`（从这里重新开一段）。全程最大值即答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
