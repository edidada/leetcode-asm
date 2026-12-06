# 1556. Thousand Separator

[LeetCode](https://leetcode.com/problems/thousand-separator/)

## 思路

先把十进制数字逐位取出并逆序存放，再从最高位开始输出，每输出三位插入一个 `.` 分隔符（第一组可能不足三位）。

## 复杂度

- 时间：O(log n)
- 空间：O(log n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
