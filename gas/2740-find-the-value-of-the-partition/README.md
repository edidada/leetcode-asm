# 2740. Find the Value of the Partition（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-value-of-the-partition/)

## 思路

把数组排序后，任何划分的两部分都分别对应一段连续区间。为了让 `max(左) - min(右)` 最小，边界一定落在相邻两个元素之间，枚举相邻差取最小值即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)（插入排序），扫描 O(n)
- 空间：O(1)

