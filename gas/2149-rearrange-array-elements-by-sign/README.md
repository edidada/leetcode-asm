# 2149. Rearrange Array Elements by Sign（GAS 版）

[LeetCode](https://leetcode.com/problems/rearrange-array-elements-by-sign/)

## 思路

使用两个写指针：正数依次放到下标 0、2、4、…，负数依次放到下标 1、3、5、…。这样既满足正负交替，也保持同类元素的相对顺序。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)（静态结果缓冲区）

