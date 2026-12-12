# 3692. Majority Frequency Characters（GAS 版）

[LeetCode](https://leetcode.com/problems/majority-frequency-characters/)

## 思路

统计每个字母的频率后按频率分组，取“字母个数最多”的频率组；数量并列时取频率更大的一组。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
