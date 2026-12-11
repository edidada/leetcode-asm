# 2233. Maximum Product After K Increments（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-product-after-k-increments/)

## 思路

要让乘积最大，每次都应该给当前最小的元素加一。用小顶堆维护数组，重复
`k` 次「取出堆顶、加一、下沉」，最后对 `1e9+7` 取模求乘积。乘积用 64 位
中间量计算，避免溢出。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n + k) log n)
- 空间：O(n)（堆的静态缓冲区）

