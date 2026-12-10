# 1281. Subtract the Product and Sum of Digits of an Integer（GAS 版）

[LeetCode](https://leetcode.com/problems/subtract-the-product-and-sum-of-digits-of-an-integer/)

## 思路

逐位分解，累计各位数字的乘积与和，最后相减。

## GAS 要点

- divl 前必须清零 edx；商留在 eax 继续下一轮。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
