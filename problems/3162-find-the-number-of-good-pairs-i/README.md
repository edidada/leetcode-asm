# 3162. Find the Number of Good Pairs I

[LeetCode](https://leetcode.com/problems/find-the-number-of-good-pairs-i/)

## 思路

枚举所有下标对 `(i, j)`，用取余判断 `nums1[i]` 是否能被 `nums2[j] * k` 整除，统计满足条件的对数。

## 复杂度

- 时间：O(n * m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
