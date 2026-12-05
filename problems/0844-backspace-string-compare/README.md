# 844. Backspace String Compare

[LeetCode](https://leetcode.com/problems/backspace-string-compare/)

## 思路

分别用栈处理退格，再比较处理后的字符串。

## 复杂度

- 时间：O(n+m)
- 空间：O(n+m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
