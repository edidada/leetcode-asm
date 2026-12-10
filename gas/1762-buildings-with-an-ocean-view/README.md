# 1762. Buildings With an Ocean View（GAS 版）

[LeetCode](https://leetcode.com/problems/buildings-with-an-ocean-view/)

## 思路

从右往左扫描并维护右侧最高楼，当前楼严格更高时拥有海景，最后把下标序列翻转。

## GAS 要点

- 收集结果时是逆序的，用首尾交换原地翻转。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
