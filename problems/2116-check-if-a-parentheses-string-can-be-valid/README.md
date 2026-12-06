# 2116. Check if a Parentheses String Can Be Valid

[LeetCode](https://leetcode.com/problems/check-if-a-parentheses-string-can-be-valid/)

## 思路

长度必须为偶数。做两遍贪心：

1. 从左到右：把可修改字符或 `'('` 视为左括号，若任意时刻平衡值小于 0 则失败；
2. 从右到左：把可修改字符或 `')'` 视为右括号，若任意时刻平衡值小于 0 则失败。

两遍都通过则可以构造合法括号串。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
