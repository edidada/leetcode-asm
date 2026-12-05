# 2643. Row With Maximum Ones

[LeetCode](https://leetcode.com/problems/row-with-maximum-ones/)

## 思路

逐行统计 1 的个数，维护当前最大数量和对应行号。只有当某行的 1 数量严格大于当前最大值时才更新，因此数量相同时自然保留行号最小的行。返回静态数组 `[row, count]`。

## 复杂度

- 时间：O(m * n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
