# 80. Remove Duplicates from Sorted Array II（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-duplicates-from-sorted-array-ii/)

## 思路

快慢指针，同一数值最多保留两个。

## GAS 要点

- %r9d 复用为当前数值的重复计数。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
