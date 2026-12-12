# 1411. Number of Ways to Paint N x 3 Grid（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-ways-to-paint-n-3-grid/)

## 思路

每一行只有两类合法涂法：

- ABA 型：两端同色（如 121），每行 6 种；
- ABC 型：三色互不相同（如 123），每行 6 种。

只有同类型的行才能上下相接，于是设 `a`、`b` 为两类各自的方案数：

\[ a' = 3a + 2b,\qquad b' = 2a + 2b \]

初值 `a = b = 6`，迭代 `n-1` 次，答案 `(a + b) mod 1e9+7`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
