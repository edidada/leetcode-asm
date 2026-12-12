# 3714. Longest Balanced Substring II（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-balanced-substring-ii/)

## 思路

平衡子串里出现的字符只可能是单字符、两种字符、三种字符三种情况。单字符就是最长同字符连续段；两种字符（如 a、b）等价于“中间不能夹第三种字符，且 a 与 b 次数相等”，按被排除字符把串切成若干段，段内用前缀差计数取最长；三种字符同时相等则用 (a-b, b-c) 作为键在哈希表里记录每个键首次出现的前缀位置。四者取最大。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
