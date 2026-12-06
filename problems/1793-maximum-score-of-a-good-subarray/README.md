# 1793. Maximum Score of a Good Subarray

[LeetCode](https://leetcode.com/problems/maximum-score-of-a-good-subarray/)

## 思路

好子数组必须包含下标 `k`，其分数为区间最小值乘以区间长度。从 `[k, k]` 开始向两侧扩展：
比较左右相邻元素，先纳入较大的一侧，这样能让区间最小值尽可能晚地下降。每扩展一步，
更新区间最小值并计算分数，取最大值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
