# 2270. Number of Ways to Split Array

[LeetCode](https://leetcode.com/problems/number-of-ways-to-split-array/)

## 思路

先遍历一次求整个数组的元素和 `total`。然后从左到右维护前缀和 `prefix`，后缀和就是 `total - prefix`。

对每个合法的切分点 `i`（`0 <= i < n - 1`），若 `prefix >= suffix`，方案数加一。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
