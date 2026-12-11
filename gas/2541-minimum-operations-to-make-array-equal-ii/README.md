# 2541. Minimum Operations to Make Array Equal II（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-array-equal-ii/)

## 思路

令 `diff[i] = nums1[i] - nums2[i]`。每次操作相当于给一个位置 `+k`、另一个位置 `-k`，所以：

- 每个 `diff[i]` 必须能被 `k` 整除；
- 所有 `diff` 之和必须为 0；
- 最少操作次数等于正 `diff` 之和除以 `k`。

`k == 0` 时无法做任何改变，两个数组必须完全相同。

## GAS 要点

- 64 位除法用 divq，被除数由 rdx:rax 给出。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

