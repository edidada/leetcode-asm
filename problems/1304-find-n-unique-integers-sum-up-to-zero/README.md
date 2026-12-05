# 1304. Find N Unique Integers Sum up to Zero

[LeetCode](https://leetcode.com/problems/find-n-unique-integers-sum-up-to-zero/)

## 思路

成对放入 `1, -1`、`2, -2`、`3, -3`……每对的和都是 0。若 `n` 为奇数，最后再补一个 0 即可得到 `n` 个互不相同且总和为 0 的整数。

## 复杂度

- 时间：O(n)
- 空间：O(n)（静态结果数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
