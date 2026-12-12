# 3746. Minimum String Length After Balanced Removals（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-string-length-after-balanced-removals/)

## 思路

任何 “a 的个数等于 b 的个数” 的子串都能整体删掉。只要 a 和 b 都还有剩余，总能找到相邻的一对 ab 或 ba（或更长的平衡段）删掉，所以最后只剩多出来的那种字符，答案是 |cnt(a) - cnt(b)|。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
