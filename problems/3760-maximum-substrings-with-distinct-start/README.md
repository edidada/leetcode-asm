# 3760. Maximum Substrings With Distinct Start

[LeetCode](https://leetcode.com/problems/maximum-substrings-with-distinct-start/)

## 思路

每段的首字符互不相同，最多只能切出「不同字符个数」段，且按每个字符各起一段即可达到。答案为不同字符的个数。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
