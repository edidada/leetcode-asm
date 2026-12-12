# 2918. Minimum Equal Sum of Two Arrays After Replacing Zeros（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-equal-sum-of-two-arrays-after-replacing-zeros/)

## 思路

0 最少要换成 1。记 `s1 = sum1 + 零的个数`（数组 1 能取到的最小和），s2 同理。

- 两边都有 0：都能继续往上加，取 `max(s1, s2)`；
- 只有一边有 0：固定那边必须已经严格小于可加那边，答案是较大的那个和；
- 都没有 0：两和相等才有解，否则 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
