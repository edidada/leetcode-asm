# 461. Hamming Distance

[LeetCode](https://leetcode.com/problems/hamming-distance/)

## 思路

两个数异或后，用 n &= n - 1 统计 1 的个数。

## 复杂度

- 时间：O(k)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
