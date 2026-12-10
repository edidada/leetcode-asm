# 1816. Truncate Sentence（GAS 版）

[LeetCode](https://leetcode.com/problems/truncate-sentence/)

## 思路

找到第 k 个空格后把它改成字符串结束符。

## GAS 要点

- 原地修改并返回原指针，无需额外缓冲区。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
