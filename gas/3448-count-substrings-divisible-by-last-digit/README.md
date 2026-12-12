# 3448. Count Substrings Divisible By Last Digit（GAS 版）

[LeetCode](https://leetcode.com/problems/count-substrings-divisible-by-last-digit/)

## 思路

对每个除数 d（1..9）分别维护“以当前位置结尾的所有子串的值 mod d”的计数表（d 个余数）。读入一个数字 dig 时，旧余数 r 变成 (10r+dig) mod d，再加上从本位置新开始的一个子串；若当前数字恰好是 d（用最后一位做除数），就把余数 0 的计数累加到答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(81n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
