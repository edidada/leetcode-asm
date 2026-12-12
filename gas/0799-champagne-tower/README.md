# 799. Champagne Tower（GAS 版）

[LeetCode](https://leetcode.com/problems/champagne-tower/)

## 思路

把第 0 行倒满 1，每行只模拟前 `row+1` 个杯子，富余部分（`>1`）对半流到下一行。目标行取 `min(1, 值)`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(query_row²)
- 空间：O(1)

