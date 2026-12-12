# 2910. Minimum Number of Groups to Create a Valid Assignment（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-groups-to-create-a-valid-assignment/)

## 思路

只有一个值的球可以拆进多个箱子，箱子大小只能是 `{g, g+1}`。设某个值出现 c 次，至少要 `k = ceil(c / (g+1))` 个箱子，可行条件是 `k * g <= c`。

于是把出现次数统计好后，从最小出现次数往下枚举 g，第一个对所有 c 都可行的 g 就给出最少箱子数，总数是 `Σ ceil(c / (g+1))`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
