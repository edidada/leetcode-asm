# 3270. Find the Key of the Numbers

[LeetCode](https://leetcode.com/problems/find-the-key-of-the-numbers/)

## 思路

将三个数都看成 4 位十进制数（高位补 0）。逐位取出三个数字，取最小值作为 key 的对应位。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
