# 1942. The Number of the Smallest Unoccupied Chair（GAS 版）

[LeetCode](https://leetcode.com/problems/the-number-of-the-smallest-unoccupied-chair/)

## 思路

按到达时间安排朋友，chair_leave 记录每把椅子的离开时间，选择编号最小的空闲椅子。

## GAS 要点

- 朋友下标先按到达时间插入排序；离开时间不晚于到达时间即可复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)
