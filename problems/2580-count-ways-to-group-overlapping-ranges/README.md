# 2580. Count Ways to Group Overlapping Ranges

[LeetCode](https://leetcode.com/problems/count-ways-to-group-overlapping-ranges/)

## 思路

把区间按左端点排序，然后线性合并所有相交（含端点接触）的区间，得到 `g` 个互不重叠的组。

每个组必须整体分到第一段或第二段，彼此独立，因此方案数为 `2^g`，对 `1e9+7` 取模（快速幂）。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)（复制一份指针数组用于排序）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
