# 3335. Total Characters in String After Transformations I（GAS 版）

[LeetCode](https://leetcode.com/problems/total-characters-in-string-after-transformations-i/)

## 思路

维护 26 个字母的计数。一次变换把所有字母后移一位，其中 `z` 会同时产生 `a` 和 `b`。重复 `t` 次后把 26 个计数求和并对 `1e9+7` 取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(|s| + 26t)
- 空间：O(26)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
