# 1832. Check if the Sentence Is Pangram（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-the-sentence-is-pangram/)

## 思路

统计 26 个字母是否都出现过。

## GAS 要点

- 字母表 26 项，扫描后逐个检查是否被标记。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
