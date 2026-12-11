# 2275. Largest Combination With Bitwise AND Greater Than Zero（GAS 版）

[LeetCode](https://leetcode.com/problems/largest-combination-with-bitwise-and-greater-than-zero/)

## 思路

一组数的按位与大于 0，等价于存在某个二进制位，这组中所有数在该位都是 1。

因此枚举 0 到 30 的每一位，统计候选数中该位为 1 的个数，所有位中的最大值就是最大组合大小。

## GAS 要点

- 位掩码用 btl 逐位判断。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(31 · n)
- 空间：O(1)

