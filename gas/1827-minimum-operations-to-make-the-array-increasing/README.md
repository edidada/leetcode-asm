# 1827. Minimum Operations to Make the Array Increasing（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-the-array-increasing/)

## 思路

贪心保证严格递增：当前元素不大于前一个时抬高到前一个加一，累加抬高量。

## GAS 要点

- 只维护前一个有效值，无需真正修改数组。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
