# 1980. Find Unique Binary String（GAS 版）

[LeetCode](https://leetcode.com/problems/find-unique-binary-string/)

## 思路

对角线构造：答案第 i 位取第 i 个串第 i 位的反码，保证与每个串都不同。

## GAS 要点

- 只需 n 位，缓冲区 32 字节足够。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
