# 2568. Minimum Impossible OR（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-impossible-or/)

## 思路

若某个 2 的幂 `2^b` 不在数组中，任何子集的按位或都不可能得到 `2^b`（低位相加只会产生别的位）。

从小到大检查 `2^0, 2^1, ...`，第一个不在数组中的即为答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(31n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
