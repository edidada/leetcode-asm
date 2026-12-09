# 3804. Number of Centered Subarrays

[LeetCode](https://leetcode.com/problems/number-of-centered-subarrays/)

## 思路

两层循环枚举区间并累加区间和，第三层在区间内查找是否存在与区间和相等的元素，存在即计数。

## 复杂度

- 时间：O(n^3)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
