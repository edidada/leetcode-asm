# 1957. Delete Characters to Make a Fancy String（GAS 版）

[LeetCode](https://leetcode.com/problems/delete-characters-to-make-fancy-string/)

## 思路

逐字符写入缓冲区，若当前字符与已写入的最后两个字符都相同则跳过。

## GAS 要点

- 输出长度不足 2 时必然可以写入；末尾补终止符。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
