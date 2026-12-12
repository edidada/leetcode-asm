# 1710. Maximum Units on a Truck（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-units-on-a-truck/)

## 思路

把行指针按每箱单元数降序排序，然后从前往后装车：能整行装就走整行，装不满时取剩余容量乘以单元数，累加即最大单元数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
