# 2109. Adding Spaces to a String（GAS 版）

[LeetCode](https://leetcode.com/problems/adding-spaces-to-a-string/)

## 思路

顺序复制字符，遇到 spaces 中记录的下标就先写一个空格。

## GAS 要点

- 空格下标严格递增，用一个游标同步推进即可。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
