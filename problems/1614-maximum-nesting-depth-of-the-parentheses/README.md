# 1614. Maximum Nesting Depth of the Parentheses

[LeetCode](https://leetcode.com/problems/maximum-nesting-depth-of-the-parentheses/)

## 思路

扫描字符串，维护当前括号深度：遇到 `'('` 深度加一并更新最大值，遇到 `')'` 深度减一，其他字符忽略。扫描结束后的最大深度即为答案。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
