# 1426. Counting Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/counting-elements/)

## 思路

用布尔表记录出现过的值，统计满足 x+1 也出现过的 x 的个数。

## GAS 要点

- 表长 1002，保证访问 x+1 时不越界。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(V)
