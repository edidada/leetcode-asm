# 2681. Power of Heroes（GAS 版）

[LeetCode](https://leetcode.com/problems/power-of-heroes/)

## 思路

升序排序后枚举每个元素作为子集最大值。设 `p` 为「以当前元素为最大值的所有子集的最小值之和」，`x` 的贡献是 `x² · (p + x)`（含只含自己一个的子集）。

处理完 `x` 后 `p` 更新为 `2p + x`：旧子集在「不加入 x / 加入 x」两种扩张下各贡献一次最小值。全程取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
