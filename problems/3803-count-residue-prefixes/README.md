# 3803. Count Residue Prefixes

[LeetCode](https://leetcode.com/problems/count-residue-prefixes/)

## 思路

按字符前缀逐步统计不同字符数 `distinct`，判断 `distinct == len % 3` 是否成立并计数。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
