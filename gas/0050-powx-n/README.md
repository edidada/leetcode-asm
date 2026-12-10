# 50. Pow(x, n)（GAS 版）

[LeetCode](https://leetcode.com/problems/powx-n/)

## 思路

指数取 64 位绝对值后做二进制快速幂，负数先把底数取倒数。

## GAS 要点

- 浮点参数走 xmm0；divsd %xmm0, %xmm1 表示 xmm1 = xmm1 / xmm0，常量 1.0 用 .double 放在只读段。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
