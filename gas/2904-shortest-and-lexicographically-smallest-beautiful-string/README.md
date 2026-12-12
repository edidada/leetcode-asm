# 2904. Shortest and Lexicographically Smallest Beautiful String（GAS 版）

[LeetCode](https://leetcode.com/problems/shortest-and-lexicographically-smallest-beautiful-string/)

## 思路

枚举左端点，向右累加 1 的个数：恰好达到 k 时得到一个候选子串（再多就不必看了），长度更短就替换；长度相同则逐字符比较字典序，取更小者。

最长只需输出 100 个字符，直接拷进静态缓冲区并补 `\0`；没有候选时返回空串。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
