# 2144. Minimum Cost of Buying Candies With Discount

[LeetCode](https://leetcode.com/problems/minimum-cost-of-buying-candies-with-discount/)

## 思路

降序排列后每买两颗最贵的就免费拿一颗，即跳过每组第三个。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
