# 1710. Maximum Units on a Truck

[LeetCode](https://leetcode.com/problems/maximum-units-on-a-truck/)

## 思路

把行指针按每箱单元数降序排序，然后从前往后装车：能整行装就走整行，装不满时取剩余容量乘以单元数，累加即最大单元数。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
