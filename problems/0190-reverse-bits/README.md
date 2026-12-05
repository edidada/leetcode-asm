# 190. Reverse Bits

[LeetCode](https://leetcode.com/problems/reverse-bits/)

## 思路

循环 32 次，把输入最低位依次拼到结果中。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
