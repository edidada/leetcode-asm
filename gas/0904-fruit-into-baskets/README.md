# 904. Fruit Into Baskets（GAS 版）

[LeetCode](https://leetcode.com/problems/fruit-into-baskets/)

## 思路

滑动窗口 + 计数表：右指针逐个扩张，一旦窗口内种类超过 2 就从左侧收缩，并维护窗口内种类数，最后取最大窗口长度。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(种类数)
