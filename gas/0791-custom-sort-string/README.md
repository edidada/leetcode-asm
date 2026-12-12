# 791. Custom Sort String（GAS 版）

[LeetCode](https://leetcode.com/problems/custom-sort-string/)

## 思路

统计 `s` 的字母频次，然后按 `order` 的字符顺序尽量输出，最后把剩余字符按自然顺序追加，得到满足 `order` 相对顺序的排列。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(|order| + |s|)
- 空间：O(1)

