# 1006. Clumsy Factorial（GAS 版）

[LeetCode](https://leetcode.com/problems/clumsy-factorial/)

## 思路

按题意模拟：运算符依次为 `*`、`/`、`+`、`-` 循环。用 `cur` 维护当前正在构造的项（乘除直接作用在它上面），遇到 `+`/`-` 时就把 `cur` 累进 `acc`，并以 `+i` 或 `-i` 开启新一项。除法用 `idiv`，保证 `cur` 为负时按 C 的向零取整。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。