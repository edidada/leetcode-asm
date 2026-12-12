# 3618. Split Array by Prime Indices（GAS 版）

[LeetCode](https://leetcode.com/problems/split-array-by-prime-indices/)

## 思路

下标为质数的元素计入 A，其余计入 B，返回两和的绝对差；质数判定用试除法。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n*sqrt(n))
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
