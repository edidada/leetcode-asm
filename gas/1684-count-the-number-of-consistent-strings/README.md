# 1684. Count the Number of Consistent Strings（GAS 版）

[LeetCode](https://leetcode.com/problems/count-the-number-of-consistent-strings/)

## 思路

先建立 allowed 字母表，再逐字符检查每个单词。

## GAS 要点

- 字母表为 26 字节；遇到不允许的字符立即跳到下一个单词。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(total chars)
- 空间：O(1)
