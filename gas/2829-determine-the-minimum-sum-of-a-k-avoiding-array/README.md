# 2829. Determine the Minimum Sum of a k-avoiding Array（GAS 版）

[LeetCode](https://leetcode.com/problems/determine-the-minimum-sum-of-a-k-avoiding-array/)

## 思路

为了总和最小，从 1 开始尽量取小的数。当取到 `k/2` 之后，区间 `(k/2, k)` 里的数都不能再用（会与前面已取的数凑成 `k`），于是后续取 `k, k+1, ...`。

设 `half = k/2`：若 `n <= half` 答案是 `1+2+...+n`；否则是 `half(half+1)/2` 加上从 `k` 开始的 `n-half` 个连续整数之和。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
