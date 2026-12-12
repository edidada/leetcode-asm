# 3386. Button with Longest Push Time（GAS 版）

[LeetCode](https://leetcode.com/problems/button-with-longest-push-time/)

## 思路

第一个事件的持续时间从 0 算起，之后每个事件的持续时间为相邻按下时刻之差。
遍历求最长持续时间；长度相同时取按钮编号最小者。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
