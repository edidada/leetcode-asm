# 1752. Check if Array Is Sorted and Rotated（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-array-is-sorted-and-rotated/)

## 思路

统计下降位置（nums[i] 大于 nums[(i+1) % n]）的个数，不超过 1 即为有序且轮转。

## GAS 要点

- 末尾下标回绕用一次比较加清零实现；结果用 setle 直接转成 0/1。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
