# 824. Goat Latin（GAS 版）

[LeetCode](https://leetcode.com/problems/goat-latin/)

## 思路

按空格切分单词：元音开头整词保留，辅音开头把首字母移到词尾；随后统一追加 `ma` 和第 `i` 个单词对应的 `i` 个 `a`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

