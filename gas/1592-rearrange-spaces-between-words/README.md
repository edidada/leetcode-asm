# 1592. Rearrange Spaces Between Words（GAS 版）

[LeetCode](https://leetcode.com/problems/rearrange-spaces-between-words/)

## 思路

统计空格数与单词数，把空格尽量平均地分配到单词之间，多余的空格放到末尾。

## GAS 要点

- 间隙数为单词数减一；只有一个单词时空格全部放末尾，避免除以零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
