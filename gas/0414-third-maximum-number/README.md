# 414. Third Maximum Number（GAS 版）

[LeetCode](https://leetcode.com/problems/third-maximum-number/)

## 思路

维护前三大且互不相同的值；不足三个时返回最大值。

## GAS 要点

- 用 64 位寄存器存值并去重，哨兵取 INT64_MIN。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
