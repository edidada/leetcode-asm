# 3750. Minimum Number of Flips to Reverse Binary String（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-flips-to-reverse-binary-string/)

## 思路

把二进制位取出后，逐对比较首尾位，每一对不相同的位两侧都需要各翻转一次。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
