# 337. House Robber III（GAS 版）

[LeetCode](https://leetcode.com/problems/house-robber-iii/)

## 思路

树形 DP，子树返回 (g, f)：g 为不抢当前结点的最优值，f 为不受限制的最优值。

## GAS 要点

- 返回值放在 (eax, edx) 两个寄存器中，父结点分别取用。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(h)
