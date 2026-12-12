# 2178. Maximum Split of Positive Even Integers（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-split-of-positive-even-integers/)

## 思路

要数量最多就尽量用小的偶数：依次取 `2,4,6,…`。只要「剩余 − 当前值 > 当前值」就继续取，否则把剩余整体作为最后一项（保证互不相同且都是偶数）。

`finalSum` 为奇数时无解，返回空数组。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(√n)
- 空间：O(√n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
