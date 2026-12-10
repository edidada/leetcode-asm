# 1858. Longest Word With All Prefixes（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-word-with-all-prefixes/)

## 思路

按（长度，字典序）排序后逐个校验：长度 1 直接合法，其余只看去掉末字符的前缀是否已合法。

## GAS 要点

- 同长度单词在排序后连续，用二分定位前缀块；比较例程先比长度再比字典序。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2 log n)
- 空间：O(n)
