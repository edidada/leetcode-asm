# 1962. Remove Stones to Minimize the Total（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-stones-to-minimize-the-total/)

## 思路

每次操作当前最大堆：移除其一半后放回，重复 k 次，剩余总和即答案。

## GAS 要点

- 用大顶堆原地维护；每次取堆顶后立即下沉修复。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n+k) log n)
- 空间：O(n)
