# 3295. Report Spam Message（GAS 版）

[LeetCode](https://leetcode.com/problems/report-spam-message/)

## 思路

对 message 中每个单词，线性扫描 bannedWords 做字符串比较；命中次数（按单词
出现次数累计）达到 2 就立即返回 true。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(|message| * |banned| * L)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
