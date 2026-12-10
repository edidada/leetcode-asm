# 2089. Find Target Indices After Sorting Array（GAS 版）

[LeetCode](https://leetcode.com/problems/find-target-indices-after-sorting-array/)

## 思路

统计小于与等于 target 的元素个数，排序后目标下标就是一段连续区间。

## GAS 要点

- 结果区间从「小于个数」开始，长度等于「等于个数」。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
