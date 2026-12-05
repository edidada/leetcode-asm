# 448. Find All Numbers Disappeared in an Array

[LeetCode](https://leetcode.com/problems/find-all-numbers-disappeared-in-an-array/)

## 思路

用标记数组记录出现过的值，再收集 1..n 中未出现的数字。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
