# 2341. Maximum Number of Pairs in Array

[LeetCode](https://leetcode.com/problems/maximum-number-of-pairs-in-array/)

## 思路

用计数数组记录 0..100 每个值出现的次数。每个值的配对数为其出现次数除以 2，剩余数为出现次数对 2 取余。最后把总对数和总剩余数写入静态数组返回。

## 复杂度

- 时间：O(n + V)，V 为值域大小（101）
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
