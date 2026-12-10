# 2185. Counting Words With a Given Prefix（GAS 版）

[LeetCode](https://leetcode.com/problems/counting-words-with-a-given-prefix/)

## 思路

遍历每个单词，与 `pref` 逐字符比较。若 `pref` 先到达结尾，则说明该单词以 `pref` 为前缀。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(总字符数)
- 空间：O(1)

