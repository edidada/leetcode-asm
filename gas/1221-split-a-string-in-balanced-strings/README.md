# 1221. Split a String in Balanced Strings（GAS 版）

[LeetCode](https://leetcode.com/problems/split-a-string-in-balanced-strings/)

## 思路

用 balance 记录 L 与 R 的数量差，每当 balance 回到 0 就切分一次。

## GAS 要点

- 比较时直接用 ASCII 常量 76（L），避免字符字面量的转义问题。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
