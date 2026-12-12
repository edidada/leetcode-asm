# 1078. Occurrences After Bigram（GAS 版）

[LeetCode](https://leetcode.com/problems/occurrences-after-bigram/)

## 思路

把 text 切成词表，枚举每个位置 i，若第 i 个词等于 first、第 i+1 个等于 second，就把第 i+2 个词拷入字符池作为答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * L)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
