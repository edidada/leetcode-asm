# 1385. Find the Distance Value Between Two Arrays（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-distance-value-between-two-arrays/)

## 思路

对 arr1 的每个元素，检查是否与 arr2 的所有元素都满足 |a-b| 大于 d。

## GAS 要点

- 先用有符号比较筛掉正向，再取负比较反向，省去绝对值计算。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n*m)
- 空间：O(1)
