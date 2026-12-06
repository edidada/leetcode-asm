# 2200. Find All K-Distant Indices in an Array

[LeetCode](https://leetcode.com/problems/find-all-k-distant-indices-in-an-array/)

## 思路

先扫描一遍，把所有等于 `key` 的下标收集到静态数组里。然后再扫描一遍每个
下标 `i`，用一个只前进不后退的指针 `j` 指向第一个 `>= i - k` 的 key 位置；
若该位置 `<= i + k`，就说明存在合法的 `j`，把 `i` 输出。两遍都是线性时间。

## 复杂度

- 时间：O(n)
- 空间：O(n)（key 位置与答案的静态缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
