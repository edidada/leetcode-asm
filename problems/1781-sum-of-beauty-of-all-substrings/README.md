# 1781. Sum of Beauty of All Substrings

[LeetCode](https://leetcode.com/problems/sum-of-beauty-of-all-substrings/)

## 思路

枚举子串的左右端点。固定左端点后向右扩展，同时维护 26 个字母的出现次数。
每次扩展后扫描这 26 个计数，取出现过的字母中的最大值与最小值，其差就是当前子串的美丽度，
累加到答案中。

## 复杂度

- 时间：O(n^2 * 26)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
