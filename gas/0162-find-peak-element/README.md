# 162. Find Peak Element（GAS 版）

[LeetCode](https://leetcode.com/problems/find-peak-element/)

## 思路

二分逼近峰点：nums[mid] < nums[mid+1] 向右，否则向左。

## GAS 要点

- shrl \, %eax 求中点，直接比较相邻元素。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
