# 343. Integer Break（GAS 版）

[LeetCode](https://leetcode.com/problems/integer-break/)

## 思路

贪心拆 3：余 1 时把一个 3 换成 2+2，余 2 时补一个 2。

## GAS 要点

- divl 求 n/3 与 n%3，再按余数缩放。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
