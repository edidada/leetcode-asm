# 2320. Count Number of Ways to Place Houses（GAS 版）

[LeetCode](https://leetcode.com/problems/count-number-of-ways-to-place-houses/)

## 思路

街道两侧的放置互相独立，先计算一侧的方案数。

一侧长度为 `n`，且不能有相邻房屋。设方案数为 `f(n)`：

- 第 `n` 个位置不放房子：`f(n-1)`
- 第 `n` 个位置放房子：前一个位置必须空，方案数 `f(n-2)`

即 `f(n) = f(n-1) + f(n-2)`，初始 `f(1) = 2`、`f(2) = 3`，这是斐波那契数列的 `Fib(n+2)`。

两侧总方案数为 `f(n)²`，对 `1000000007` 取模。

## GAS 要点

- 64 位除法用 divq，被除数由 rdx:rax 给出。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

