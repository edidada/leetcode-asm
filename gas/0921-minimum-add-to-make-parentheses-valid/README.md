# 921. Minimum Add to Make Parentheses Valid（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-add-to-make-parentheses-valid/)

## 思路

线性扫描维护未匹配深度：遇到右括号且深度为 0 时累加一个待补右括号，结束时再加上剩余的未闭合左括号数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
