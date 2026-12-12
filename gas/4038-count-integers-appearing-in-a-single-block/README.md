# 4038. Count Integers Appearing in a Single Block（GAS 版）

[LeetCode](https://leetcode.com/problems/count-integers-appearing-in-a-single-block/)

## 思路

对每个首次出现的值扫描全数组，统计它被其它值隔开的连续块数量，块数为 1 即为特殊整数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
