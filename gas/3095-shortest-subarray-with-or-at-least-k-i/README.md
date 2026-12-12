# 3095. Shortest Subarray With OR at Least K I（GAS 版）

[LeetCode](https://leetcode.com/problems/shortest-subarray-with-or-at-least-k-i/)

## 思路

枚举子数组的左端点，向右扩展并累加按位或。第一次满足 OR >= k 时，当前长度就是该左端点下的最短长度，更新答案后换下一个左端点。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

