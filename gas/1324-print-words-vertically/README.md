# 1324. Print Words Vertically（GAS 版）

[LeetCode](https://leetcode.com/problems/print-words-vertically/)

## 思路

先按空格把句子切成单词并记录各自的起点与长度，求出最长单词长度 L；然后对每一列 i（0..L-1）拼接所有单词的第 i 个字符，单词不够长就补空格，最后裁掉行尾空格得到该行字符串。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(L * W + total)
- 空间：O(L * W)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
