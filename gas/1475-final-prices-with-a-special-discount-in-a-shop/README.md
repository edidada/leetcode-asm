# 1475. Final Prices With a Special Discount in a Shop（GAS 版）

[LeetCode](https://leetcode.com/problems/final-prices-with-a-special-discount-in-a-shop/)

## 思路

对每个价格向右找第一个小于等于它的价格作为折扣，找不到则不打折。

## GAS 要点

- 内层循环命中即折扣并跳出，未命中则保留原价。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)
