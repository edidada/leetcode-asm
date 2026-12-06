# 1689. Partitioning Into Minimum Number Of Deci-Binary Numbers

[LeetCode](https://leetcode.com/problems/partitioning-into-minimum-number-of-deci-binary-numbers/)

## 思路

每个 deci-binary 数的每一位只能是 0 或 1。要凑出目标数字的某一位 `d`，
至少需要 `d` 个 deci-binary 数在这一位贡献 1。因此答案就是字符串中最大
的数字。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
