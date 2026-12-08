# 3185. Count Pairs That Form a Complete Day II

[LeetCode](https://leetcode.com/problems/count-pairs-that-form-a-complete-day-ii/)

## 思路

将每个小时数对 24 取余并计数。能和余数 r 凑成 24 的只有 0/0、12/12 以及 r/(24-r) 这些组合，分别统计后再用 64 位整数累加。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
