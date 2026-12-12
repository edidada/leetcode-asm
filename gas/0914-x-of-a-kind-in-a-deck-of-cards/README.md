# 914. X of a Kind in a Deck of Cards（GAS 版）

[LeetCode](https://leetcode.com/problems/x-of-a-kind-in-a-deck-of-cards/)

## 思路

统计每个点数的出现次数，把所有次数取最大公约数；只要 gcd ≥ 2 就能按 X = gcd 分组。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V)
- 空间：O(V)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
