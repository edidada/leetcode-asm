# 2124. Check if All A's Appears Before All B's

[LeetCode](https://leetcode.com/problems/check-if-all-as-appears-before-all-bs/)

## 思路

从左到右扫描，记录是否已经遇到过 `b`。若在遇到 `b` 之后又看到 `a`，说明存在 `ba` 子串，返回 false；否则返回 true。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
