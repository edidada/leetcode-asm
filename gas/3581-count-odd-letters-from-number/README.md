# 3581. Count Odd Letters from Number（GAS 版）

[LeetCode](https://leetcode.com/problems/count-odd-letters-from-number/)

## 思路

把每个数位换成英文单词后拼接，对字母做奇偶翻转，最后统计奇偶为奇的字母个数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(d)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
