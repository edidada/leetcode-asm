# 594. Longest Harmonious Subsequence

[LeetCode](https://leetcode.com/problems/longest-harmonious-subsequence/)

## 思路

升序排序后统计每段相同值的长度，相邻两段值差为 1 时其长度和即为候选答案。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
