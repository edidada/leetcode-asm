# 2395. Find Subarrays With Equal Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/find-subarrays-with-equal-sum/)

## 思路

长度恰好为 2 的子数组由相邻两个元素组成。枚举所有相邻元素之和，用双重循环两两比较；若出现相等则返回 `true`。数组长度至多 1000，O(n²) 足够。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

