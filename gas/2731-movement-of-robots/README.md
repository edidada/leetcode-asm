# 2731. Movement of Robots（GAS 版）

[LeetCode](https://leetcode.com/problems/movement-of-robots/)

## 思路

两机器人相撞后反向，与「互相穿过继续走」的最终位置分布完全一致，所以直接算 `nums[i] ± d`。

把这些位置排序，两两距离之和可用公式 `Σ (2i + 1 - n) · pos[i]` 一次扫出，边算边对 1e9+7 取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
