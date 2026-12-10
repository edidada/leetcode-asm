# 1657. Determine if Two Strings Are Close（GAS 版）

[LeetCode](https://leetcode.com/problems/determine-if-two-strings-are-close/)

## 思路

长度相同、字符集合相同、频次多重集合相同，三者齐备才等价。

## GAS 要点

- 两个 26 项计数数组放在栈上；分别插入排序后逐项比较。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 26^2)
- 空间：O(1)
