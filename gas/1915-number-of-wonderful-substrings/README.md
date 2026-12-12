# 1915. Number of Wonderful Substrings（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-wonderful-substrings/)

## 思路

用 10 位掩码表示每个字母出现次数的奇偶性。子串 `(l, r]` 是 wonderful 等价于两个前缀掩码相同（全偶）或只差一位（恰好一个字母奇数次）。扫描时先累加"同掩码"的个数，再累加"翻转任一位后相同"的个数，最后把当前掩码计数加一。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(10n)
- 空间：O(2¹⁰)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
