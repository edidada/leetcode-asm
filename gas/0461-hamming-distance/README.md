# 461. Hamming Distance（GAS 版）

[LeetCode](https://leetcode.com/problems/hamming-distance/)

## 思路

异或后统计 1 的个数。

## GAS 要点

- n &= n - 1 循环消掉最低位的 1。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(k)
- 空间：O(1)
