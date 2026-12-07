# 2434. Using a Robot to Print the Lexicographically Smallest String

[LeetCode](https://leetcode.com/problems/using-a-robot-to-print-the-lexicographically-smallest-string/)

## 思路

先预处理后缀最小字符。机器人从左到右把字符压入栈，只要栈顶字符不大于剩余未处理部分的最小字符，就把它弹出并写入结果。这样能保证输出字典序最小。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
