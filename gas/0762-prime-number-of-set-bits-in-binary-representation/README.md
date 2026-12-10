# 762. Prime Number of Set Bits in Binary Representation（GAS 版）

[LeetCode](https://leetcode.com/problems/prime-number-of-set-bits-in-binary-representation/)

## 思路

统计每个数 1 的个数，再用位掩码查质数表判断。

## GAS 要点

- 掩码 665772 对应 {2,3,5,7,11,13,17,19}，btl 查位。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n log V)
- 空间：O(1)
