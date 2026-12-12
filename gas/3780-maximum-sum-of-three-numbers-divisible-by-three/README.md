# 3780. Maximum Sum of Three Numbers Divisible by Three（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-sum-of-three-numbers-divisible-by-three/)

## 思路

按余数维护每类最大的三个元素，再枚举 (0,0,0)/(1,1,1)/(2,2,2)/(0,1,2) 四种组合取最大和。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
