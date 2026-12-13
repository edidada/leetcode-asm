# 504. Base 7

[LeetCode](https://leetcode.com/problems/base-7/)

## 思路

不断取模 7 得到低位数字，从缓冲区尾部往前填，最后按需在前面补负号。

## 复杂度

- 时间 O(log n)，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
