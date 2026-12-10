# 806. Number of Lines To Write String（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-lines-to-write-string/)

## 思路

每行最多 100 单位宽度，逐字符累加并模拟换行。

## GAS 要点

- 结果写静态二元数组：行数 + 最后一行宽度。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
