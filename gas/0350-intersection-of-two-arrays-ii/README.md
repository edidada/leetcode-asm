# 350. Intersection of Two Arrays II（GAS 版）

[LeetCode](https://leetcode.com/problems/intersection-of-two-arrays-ii/)

## 思路

统计 nums1 每个值的出现次数，扫描 nums2 时依次消耗。

## GAS 要点

- 计数减到 0 后 jle 跳过，保留重复元素。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n+m)
- 空间：O(V)
