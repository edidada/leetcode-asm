# 1431. Kids With the Greatest Number of Candies（GAS 版）

[LeetCode](https://leetcode.com/problems/kids-with-the-greatest-number-of-candies/)

## 思路

先求当前最大糖果数，再判断每个孩子加上额外糖果后能否达到最大值。

## GAS 要点

- setge 把比较结果直接写成字节，结果数组用 bool 布局。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
