# 3582. Generate Tag for Video Caption（GAS 版）

[LeetCode](https://leetcode.com/problems/generate-tag-for-video-caption/)

## 思路

按空格切词，首词全小写、其余词仅首字母大写，拼接后加 #，并截断到 100 个字符。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
