# 1805. Number of Different Integers in a String（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-different-integers-in-a-string/)

## 思路

扫描所有连续数字串，去掉前导零后按字符串比较去重。

## GAS 要点

- 数字可能很长，只保存指针与长度；用 16 位长度表加 8 字节指针表。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)
