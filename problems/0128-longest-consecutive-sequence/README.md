# 128. Longest Consecutive Sequence

[LeetCode](https://leetcode.com/problems/longest-consecutive-sequence/)

## 思路

复制数组后 qsort，再线性扫描统计连续段长度，重复值跳过。

## 复杂度

- 时间 O(n log n)，空间 O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
