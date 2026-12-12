# 1006. Clumsy Factorial

[LeetCode](https://leetcode.com/problems/clumsy-factorial/)

## 思路

按题意模拟：运算符依次为 `*`、`/`、`+`、`-` 循环。用 `cur` 维护当前正在构造的项（乘除直接作用在它上面），遇到 `+`/`-` 时就把 `cur` 累进 `acc`，并以 `+i` 或 `-i` 开启新一项。除法用 `idiv`，保证 `cur` 为负时按 C 的向零取整。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。