# 2475. Number of Unequal Triplets in Array（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-unequal-triplets-in-array/)

## 思路

直接三重循环枚举所有满足 `i < j < k` 的下标组合，检查三个元素是否两两不相等并计数。数组长度不超过 100，O(n³) 可以接受。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n³)
- 空间：O(1)

