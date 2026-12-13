# 299. Bulls and Cows

[LeetCode](https://leetcode.com/problems/bulls-and-cows/)

## 思路

先统计同位相等的 bulls；非 bull 位置分别累计两串的数字频次，cows 取各数字两侧频次的较小值之和。

## 复杂度

- 时间 O(n)，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
