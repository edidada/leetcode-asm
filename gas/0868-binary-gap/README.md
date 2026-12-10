# 868. Binary Gap（GAS 版）

[LeetCode](https://leetcode.com/problems/binary-gap/)

## 思路

逐位扫描二进制表示，记录上一个 1 的下标并更新最大间距。

## GAS 要点

- 用 -1 表示尚未遇到 1，shrl 逐位移除最低位。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
