# 3174. Clear Digits

[LeetCode](https://leetcode.com/problems/clear-digits/)

## 思路

把字符串当作栈处理：字母入栈；遇到数字时若栈非空，则弹出最近的字母。剩下的内容就是结果。

## 复杂度

- 时间：O(n)
- 空间：O(n)（静态结果缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
