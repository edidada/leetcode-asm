# 3736. Minimum Moves to Equal Array Elements III（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-moves-to-equal-array-elements-iii/)

## 思路

只能把元素变大，所以最终都要变成当前最大值。答案是 sum(max - nums[i])。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
