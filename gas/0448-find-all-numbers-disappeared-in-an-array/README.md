# 448. Find All Numbers Disappeared in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/find-all-numbers-disappeared-in-an-array/)

## 思路

标记数组记录出现过的值，再收集 1..n 中未出现的数字。

## GAS 要点

- movb \, (%r8,%rax) 以值直接作字节下标。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
