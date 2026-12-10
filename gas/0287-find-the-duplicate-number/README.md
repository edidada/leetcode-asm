# 287. Find the Duplicate Number（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-duplicate-number/)

## 思路

把数组当作链表 i -> nums[i]，Floyd 判环后从头同步前进找环入口。

## GAS 要点

- movslq %eax, %rdx 把 32 位下标扩成 64 位用于寻址。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
