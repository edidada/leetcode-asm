# 68. Text Justification

[LeetCode](https://leetcode.com/problems/text-justification/)

## 思路

贪心装词：累加词长与词间最小空格不超过 maxWidth 就继续装。最后一行或只有一个词时左对齐，右侧补空格；否则把多余空格按 gaps 均分，前 `spaces % gaps` 个间隔多分一个空格。

## 复杂度

- 时间 O(总字符数)，空间 O(总字符数)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。