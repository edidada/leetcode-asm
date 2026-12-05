# 338. Counting Bits

[LeetCode](https://leetcode.com/problems/counting-bits/)

## 思路

动态规划：result[i] = result[i >> 1] + (i & 1)。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
