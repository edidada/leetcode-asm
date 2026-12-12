# 3706. Maximum Distance Between Unequal Words in Array II（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-distance-between-unequal-words-in-array-ii/)

## 思路

只需考虑两种极端：与首词不同的最右下标、与末词不同的最左下标，取二者距离的最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n*L)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
