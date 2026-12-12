# 949. Largest Time for Given Digits（GAS 版）

[LeetCode](https://leetcode.com/problems/largest-time-for-given-digits/)

## 思路

四个数字共 4! = 24 种排列，逐一拼成 `HHMM` 并校验 `HH < 24`、`MM < 60`，取总分钟数最大者格式化输出；无合法排列返回空串。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)（24 种排列）
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
