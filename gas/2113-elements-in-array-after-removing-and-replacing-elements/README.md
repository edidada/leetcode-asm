# 2113. Elements in Array After Removing and Replacing Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/elements-in-array-after-removing-and-replacing-elements/)

## 思路

过程以 2n 为周期：删除阶段长度为 n-t、元素为 nums[i+t]；恢复阶段长度为 t-n、元素为 nums[i]。

## GAS 要点

- 时间先对 2n 取模；下标越界返回 -1。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(q)
- 空间：O(q)
