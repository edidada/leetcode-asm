# 1365. How Many Numbers Are Smaller Than the Current Number（GAS 版）

[LeetCode](https://leetcode.com/problems/how-many-numbers-are-smaller-than-the-current-number/)

## 思路

对每个元素再次扫描数组，统计比它小的元素个数并写入结果缓冲区。

## GAS 要点

- 结果数组放 .bss，直接返回其地址；返回长度等于输入长度。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)
