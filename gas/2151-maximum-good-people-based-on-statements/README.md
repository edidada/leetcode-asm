# 2151. Maximum Good People Based on Statements（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-good-people-based-on-statements/)

## 思路

`n ≤ 15`，直接枚举「好人」集合的位掩码（共 `2^n` 种）。对每个掩码校验：

- 好人的每句话都必须成立：说 `j` 好则 `j` 必须在掩码里，说 `j` 坏则 `j` 不能在掩码里；
- 坏人的话不作约束（可以真可以假）。

合法掩码的位数就是人数，取最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(2ⁿ·n²)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
