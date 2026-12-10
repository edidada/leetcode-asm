# 496. Next Greater Element I（GAS 版）

[LeetCode](https://leetcode.com/problems/next-greater-element-i/)

## 思路

对 nums1 每个元素在 nums2 中定位后向右找第一个更大值，找不到记 -1。

## GAS 要点

- 结果写静态数组，返回指针放在 r9 全程保留。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n1*n2)
- 空间：O(n1)
