# 162. Find Peak Element

[LeetCode](https://leetcode.com/problems/find-peak-element/)

## 思路

二分逼近：中点比右邻小就向右走，否则向左走，最后落在峰点。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
