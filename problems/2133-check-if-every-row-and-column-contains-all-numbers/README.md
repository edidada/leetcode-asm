# 2133. Check if Every Row and Column Contains All Numbers

[LeetCode](https://leetcode.com/problems/check-if-every-row-and-column-contains-all-numbers/)

## 思路

借助一个 1..n 的计数数组：先逐行检查，每个值必须在 1..n 且未出现过，然后再逐列做同样的检查（每检查一行/列前清空计数）。任何越界或重复都返回 `false`。

## 复杂度

- 时间：O(n²)
- 空间：O(n)（静态计数数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
