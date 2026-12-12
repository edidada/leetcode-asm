# 1072. Flip Columns For Maximum Number of Equal Rows（GAS 版）

[LeetCode](https://leetcode.com/problems/flip-columns-for-maximum-number-of-equal-rows/)

## 思路

翻转某一列会把该列所有行同时取反，因此两行 `A`、`B` 翻转后能相等，当且仅当 `A` 与 `B` 要么完全相同，要么逐位相反。

于是对每一行统计「与它相同或互补」的行数，取最大值。注意互补关系是传递的，所以按这个统计得到的就是这一组能凑成的最大行数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m² · n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。