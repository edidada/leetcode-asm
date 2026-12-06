# 1021. Remove Outermost Parentheses

[LeetCode](https://leetcode.com/problems/remove-outermost-parentheses/)

## 思路

用一个深度计数器：只有在深度大于 0 时才把字符写入结果缓冲区。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
