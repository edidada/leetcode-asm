# 1629. Slowest Key（GAS 版）

[LeetCode](https://leetcode.com/problems/slowest-key/)

## 思路

计算每次按键的持续时间，维护最大持续时间；时间相同时取字典序更大的键。

## GAS 要点

- 比较顺序为：先比时长，再比字符 ASCII 值。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
