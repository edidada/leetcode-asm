# 1287. Element Appearing More Than 25% In Sorted Array（GAS 版）

[LeetCode](https://leetcode.com/problems/element-appearing-more-than-25-in-sorted-array/)

## 思路

数组有序，相同元素连续出现，顺序统计每段长度，超过 arrSize/4 即返回。

## GAS 要点

- 阈值用 shrl $2 得到，边扫描边比较省去二次遍历。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
