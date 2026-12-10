# 1502. Can Make Arithmetic Progression From Sequence（GAS 版）

[LeetCode](https://leetcode.com/problems/can-make-arithmetic-progression-from-sequence/)

## 思路

复制数组并排序，然后检查相邻差值是否全部相等。

## GAS 要点

- 插入排序的落位地址用 4(%r8,%rdx,4)，rdx 为 -1 时正好落在首元素。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)
