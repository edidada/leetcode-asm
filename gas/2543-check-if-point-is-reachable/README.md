# 2543. Check if Point Is Reachable（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-point-is-reachable/)

## 思路

减法和翻倍操作都不会改变 `gcd(x, y)` 的奇数部分：`gcd(x, y-x) = gcd(x, y)`，`gcd(2x, y)` 只可能在 `gcd(x, y)` 上多乘一个 2。

从 `(1,1)` 出发，`gcd` 永远是 2 的幂。反过来只有 2 的幂也能构造出来，所以判据就是 `gcd(targetX, targetY)` 是否为 2 的幂。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
