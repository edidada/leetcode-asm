# 893. Groups of Special-Equivalent Strings（GAS 版）

[LeetCode](https://leetcode.com/problems/groups-of-special-equivalent-strings/)

## 思路

特殊等价允许任意交换偶数位之间、奇数位之间的字符，因此两个串等价当且仅当“偶数位字符计数向量”与“奇数位字符计数向量”都相同。为每个单词算 52 字节的计数向量并去重即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n·L + n²·52)
- 空间：O(n)
