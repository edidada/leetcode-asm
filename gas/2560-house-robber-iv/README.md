# 2560. House Robber IV（GAS 版）

[LeetCode](https://leetcode.com/problems/house-robber-iv/)

## 思路

二分能力值 `cap`。判定可行时只能偷金额不超过 `cap` 的房子，贪心从左往右扫：能偷就偷并跳过下一间，这样偷到的数量最多。数量达到 `k` 即 `cap` 可行。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log V)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
