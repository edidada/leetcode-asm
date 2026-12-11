# 2525. Categorize Box According to Criteria（GAS 版）

[LeetCode](https://leetcode.com/problems/categorize-box-according-to-criteria/)

## 思路

先判断是否 Bulky：任意一维不小于 `10^4`，或体积不小于 `10^9`。当所有维度都小于 `10^4` 时体积不超过 `10^12`，因此用 64 位乘法安全。再判断 `mass >= 100` 是否 Heavy，最后组合两个标志返回对应字符串。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

