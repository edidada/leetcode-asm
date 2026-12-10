# 1337. The K Weakest Rows in a Matrix（GAS 版）

[LeetCode](https://leetcode.com/problems/the-k-weakest-rows-in-a-matrix/)

## 思路

统计每行 1 的数量，再做 k 轮稳定选择，数量相同取下标更小者。

## GAS 要点

- 选择时严格小于才更新，天然保证下标稳定优先；used 表避免重复选取。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m*n + k*m)
- 空间：O(m)
