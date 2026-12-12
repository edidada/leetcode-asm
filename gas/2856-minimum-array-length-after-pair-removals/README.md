# 2856. Minimum Array Length After Pair Removals（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-array-length-after-pair-removals/)

## 思路

每次删除两个不同的值。设出现次数最多的元素有 `mx` 个，其余共 `n - mx` 个：

- 若 `mx > n - mx`，其余元素只能消掉 `n - mx` 个众数元素，剩下 `mx - (n - mx)`；
- 否则可以两两配平，剩余 `n` 的奇偶性。

输入已升序，最长连续段长度即 `mx`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
