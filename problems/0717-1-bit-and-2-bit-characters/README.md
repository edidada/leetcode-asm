# 717. 1-bit and 2-bit Characters

[LeetCode](https://leetcode.com/problems/1-bit-and-2-bit-characters/)

## 思路

从前往后按编码规则跳转，判断最后一个字符是否单独作为一个 1-bit 0。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
