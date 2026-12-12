# 3173. Bitwise OR of Adjacent Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/bitwise-or-of-adjacent-elements/)

## 思路

结果数组长度为 `n-1`，第 i 个元素就是 `nums[i] | nums[i+1]`，顺序计算即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)（结果数组）

