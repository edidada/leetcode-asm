# 349. Intersection of Two Arrays（GAS 版）

[LeetCode](https://leetcode.com/problems/intersection-of-two-arrays/)

## 思路

标记数组记录 nums1 的值，扫描 nums2 时去重收集。

## GAS 要点

- 收集后把标记清零，保证结果唯一。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n+m)
- 空间：O(V)
