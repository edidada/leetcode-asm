# 748. Shortest Completing Word（GAS 版）

[LeetCode](https://leetcode.com/problems/shortest-completing-word/)

## 思路

先从牌照里统计各字母的需求（大小写统一、跳过数字和空格），再对每个候选单词统计字母频次，逐一比较是否满足全部需求；满足时若长度更短就更新答案，保证同样长度时保留最先出现的单词。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(total chars * 26)
- 空间：O(1)

