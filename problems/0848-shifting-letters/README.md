# 848. Shifting Letters

[LeetCode](https://leetcode.com/problems/shifting-letters/)

## 思路

从后往前的位移可以前缀累加：先求总位移，再顺序维护前缀和，则第 i 位的位移是 `总位移 - 前缀`。取模 26 后对字符循环移位。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
