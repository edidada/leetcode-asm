# 3001. Minimum Moves to Capture the Queen（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-moves-to-capture-the-queen/)

## 思路

最多两步（车先横竖走一步让开或逼近，再吃）。一步能吃的情形只有两种：

- 车与皇后同行/同列，且象不在两者之间；
- 象与皇后同对角线，且车不在两者之间。

两者都不成立就是 2。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
