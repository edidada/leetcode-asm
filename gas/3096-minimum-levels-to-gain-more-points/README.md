# 3096. Minimum Levels to Gain More Points（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-levels-to-gain-more-points/)

## 思路

把 possible[i] 映射成分数（1 记 +1，0 记 -1）。先算总分，再从左往右前缀累加：切在 i（Daniel 拿 0..i）时，Daniel 得 pre，Bob 得 total - pre，只要 `pre > total - pre` 就是合法切分，取最小的 i+1。都不能就返回 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.

