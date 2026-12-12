# 2875. Minimum Size Subarray in Infinite Array（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-size-subarray-in-infinite-array/)

## 思路

设整个数组之和为 S。目标 target 可以拆成 `q * S + r`：q 段完整周期必然要被整段取走（因为任何窗口都按周期重复），剩下的余数 r 需要在「数组接自己一遍」的 2n 长度上找最短窗口。

- r == 0 时答案就是 `q * n`；
- r > 0 时在 2n 数组上滑动窗口找和为 r 的最短窗口，长度记 len，答案为 `q * n + len`；找不到返回 -1；
- S == 0 时只有 target 也为 0 才有解。

窗口用左右双指针维护，和用 64 位寄存器避免溢出。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
