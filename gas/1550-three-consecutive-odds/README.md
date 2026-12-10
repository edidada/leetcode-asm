# 1550. Three Consecutive Odds（GAS 版）

[LeetCode](https://leetcode.com/problems/three-consecutive-odds/)

## 思路

扫描数组，维护当前连续奇数的长度，达到 3 即返回 true。

## GAS 要点

- testl 对内存操作数直接测最低位判断奇偶；遇到偶数长度清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
