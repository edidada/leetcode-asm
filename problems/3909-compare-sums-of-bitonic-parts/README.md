# 3909. Compare Sums of Bitonic Parts

[LeetCode](https://leetcode.com/problems/compare-sums-of-bitonic-parts/)

## 思路

从左扫描找第一个「后一个元素变小」的位置作为峰值，再分别对 `[0..peak]` 与 `[peak..n-1]` 求和，比较后返回 0 / 1 / -1。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
