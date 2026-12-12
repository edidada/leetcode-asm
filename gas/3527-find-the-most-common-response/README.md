# 3527. Find the Most Common Response（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-most-common-response/)

## 思路

先按天去重，再用线性表对每个回答累计天数；最后取出现天数最多者，并列时取字典序最小。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n*m)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
