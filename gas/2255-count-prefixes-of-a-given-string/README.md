# 2255. Count Prefixes of a Given String（GAS 版）

[LeetCode](https://leetcode.com/problems/count-prefixes-of-a-given-string/)

## 思路

遍历每个单词，与 `s` 从前往后逐字符比较。如果单词先到达结尾，说明该单词是 `s` 的前缀。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(总字符数)
- 空间：O(1)

