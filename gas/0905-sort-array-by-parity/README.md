# 905. Sort Array By Parity（GAS 版）

[LeetCode](https://leetcode.com/problems/sort-array-by-parity/)

## 思路

双指针原地交换：偶数放前、奇数放后。

## GAS 要点

- testl \, (mem) 直接以内存操作数判断奇偶。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
