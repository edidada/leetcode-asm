# 1023. Camelcase Matching（GAS 版）

[LeetCode](https://leetcode.com/problems/camelcase-matching/)

## 思路

对每个 query 用双指针和 pattern 匹配：遇到大写字母就必须和 pattern 当前字符相同（否则不匹配，因为 pattern 里的大写字母不能凭空跳过）；遇到小写字母，若和 pattern 当前字符相同就一起前进，不同就跳过。扫完 query 后 pattern 必须也正好走完。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(总字符数)
- 空间：O(queries 数)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。