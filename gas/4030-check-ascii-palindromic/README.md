# 4030. Check ASCII Palindromic（GAS 版）

[LeetCode](https://leetcode.com/problems/check-ascii-palindromic/)

## 思路

把字符串长度乘以 8 得到总位数，用双指针从未尾两端逐位比较；取位时先按 `pos/8` 定位字符，再按 `7 - pos%8` 右移取最低位。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
