# 921. Minimum Add to Make Parentheses Valid

[LeetCode](https://leetcode.com/problems/minimum-add-to-make-parentheses-valid/)

## 思路

线性扫描维护未匹配深度：遇到右括号且深度为 0 时累加一个待补右括号，结束时再加上剩余的未闭合左括号数。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
