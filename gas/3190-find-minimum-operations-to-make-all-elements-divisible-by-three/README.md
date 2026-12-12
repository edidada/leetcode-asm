# 3190. Find Minimum Operations to Make All Elements Divisible by Three（GAS 版）

[LeetCode](https://leetcode.com/problems/find-minimum-operations-to-make-all-elements-divisible-by-three/)

## 思路

对一个元素加一或减一总能使其被 3 整除（只差 1）。因此答案就是不能被 3 整除的元素个数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

