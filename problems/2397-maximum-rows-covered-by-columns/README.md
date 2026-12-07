# 2397. Maximum Rows Covered by Columns

[LeetCode](https://leetcode.com/problems/maximum-rows-covered-by-columns/)

## 思路

先把每一行压缩成一个列位掩码。枚举所有包含 `numSelect` 列的列集合，逐行检查该行的掩码是否被列集合完全包含，统计覆盖行数并取最大值。

## 复杂度

- 时间：O(2^n · m · n)
- 空间：O(m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
