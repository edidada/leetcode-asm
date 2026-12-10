# 1051. Height Checker（GAS 版）

[LeetCode](https://leetcode.com/problems/height-checker/)

## 思路

身高范围 1..100，计数排序后与原数组逐位比较统计错位个数。

## GAS 要点

- 按身高值展开计数，边展开边与原地数组比较。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n + V)
- 空间：O(V)
