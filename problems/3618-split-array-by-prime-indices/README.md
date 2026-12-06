# 3618. Split Array by Prime Indices

[LeetCode](https://leetcode.com/problems/split-array-by-prime-indices/)

## 思路

下标为质数的元素计入 A，其余计入 B，返回两和的绝对差；质数判定用试除法。

## 复杂度

- 时间：O(n*sqrt(n))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
