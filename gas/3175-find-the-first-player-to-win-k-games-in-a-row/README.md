# 3175. Find the First Player to Win K Games in a Row（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-first-player-to-win-k-games-in-a-row/)

## 思路

按规则模拟：winner 从 0 开始，依次与下一个玩家比较，赢的人留下并把连胜数加一（换人时连胜数重置为 1）。连胜数达到 k 立即返回。因为一旦最强的人上场就再也不会输，循环到队尾仍没达到 k 时答案就是当前 winner。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.

