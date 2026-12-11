# 2798. Number of Employees Who Met the Target（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-employees-who-met-the-target/)

## 思路

遍历 `hours` 数组，统计满足 `hours[i] >= target` 的元素个数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

