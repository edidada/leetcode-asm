# 1718. Construct the Lexicographically Largest Valid Sequence（GAS 版）

[LeetCode](https://leetcode.com/problems/construct-the-lexicographically-largest-valid-sequence/)

## 思路

长度固定为 `2n-1`。从左到右逐位填，候选值按 `n` 递减尝试，第一个能填满的方案就是字典序最大的解（回溯 + 剪枝）：

- 数值 `1` 只出现一次；
- 数值 `v > 1` 必须出现两次，间隔恰好 `v` 个位置，因此落点 `pos` 与 `pos+v` 都要在范围内且为空。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n!) 量级，实际剪枝很强
- 空间：O(n)（递归栈 + 结果数组）

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
