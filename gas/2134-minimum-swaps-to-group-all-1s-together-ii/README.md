# 2134. Minimum Swaps to Group All 1's Together II（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-swaps-to-group-all-1s-together-ii/)

## 思路

设数组中 1 的总数为 `k`。最终所有 1 会占据长度为 `k` 的连续区间。由于数组是环形的，用长度为 `k` 的滑动窗口枚举所有可能的连续区间，窗口内 0 的个数就是需要交换的次数，取最小值。

## GAS 要点

- 比较结果用 cmov 做无分支选择。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

