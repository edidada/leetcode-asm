# 1995. Count Special Quadruplets（GAS 版）

[LeetCode](https://leetcode.com/problems/count-special-quadruplets/)

## 思路

四重循环枚举下标，统计三元素之和等于第四个元素的组合数。

## GAS 要点

- 循环边界保证严格递增下标；内层每次重算和即可。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^4)
- 空间：O(1)
