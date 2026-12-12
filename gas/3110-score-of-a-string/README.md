# 3110. Score of a String（GAS 版）

[LeetCode](https://leetcode.com/problems/score-of-a-string/)

## 思路

遍历字符串，累加每一对相邻字符 ASCII 码之差的绝对值。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

