# 1817. Finding the Users Active Minutes（GAS 版）

[LeetCode](https://leetcode.com/problems/finding-the-users-active-minutes/)

## 思路

把 (用户 id, 分钟) 编码成 64 位整数排序，统计每个用户的唯一分钟数，再按活跃分钟数分桶。

## GAS 要点

- key 为 (id<<32)|minute，排序后同一用户的记录连续；超过 k 的活跃分钟数没有对应桶。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)
