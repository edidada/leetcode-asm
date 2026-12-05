# 20. Valid Parentheses

[LeetCode](https://leetcode.com/problems/valid-parentheses/)

## 思路

用静态字节数组模拟栈，左括号入栈，右括号与栈顶匹配。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
