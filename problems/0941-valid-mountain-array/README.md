# 941. Valid Mountain Array

[LeetCode](https://leetcode.com/problems/valid-mountain-array/)

## 思路

先严格上升，再严格下降，且两端都要有坡。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
