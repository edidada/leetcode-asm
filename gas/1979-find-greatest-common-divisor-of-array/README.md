# 1979. Find Greatest Common Divisor of Array（GAS 版）

[LeetCode](https://leetcode.com/problems/find-greatest-common-divisor-of-array/)

## 思路

先求数组最小值与最大值，再用欧几里得算法求最大公约数。

## GAS 要点

- 欧几里得循环用 divl 取余，商与余数交替作为下一轮参数。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + log V)
- 空间：O(1)
