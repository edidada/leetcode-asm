# 3442. Maximum Difference Between Even and Odd Frequency I（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-difference-between-even-and-odd-frequency-i/)

## 思路

统计每个字母的出现频次，分别找出最大的奇数频次和最小的偶数频次，
两者之差即为答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 26)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
