# 970. Powerful Integers（GAS 版）

[LeetCode](https://leetcode.com/problems/powerful-integers/)

## 思路

枚举 `x^i`（i 递增直到超过 bound，x = 1 时只取一次）与 `y^j` 全部组合，和不超过 bound 就加入结果并按线性扫描去重。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log²bound · 答案数)
- 空间：O(答案数)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
