# 3921. Score Validator（GAS 版）

[LeetCode](https://leetcode.com/problems/score-validator/)

## 思路

按事件类型分派：`W` 只加计数器并在到 10 时立即结束，`WD`/`NB` 固定 +1，其余单字符事件把字符转成数字累加，最后返回 `[score, counter]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
