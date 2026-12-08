# 3196. Maximize Total Cost of Alternating Subarrays

[LeetCode](https://leetcode.com/problems/maximize-total-cost-of-alternating-subarrays/)

## 思路

把问题看成给每个元素选择正负号：每个子数组的第一个元素为正，之后交替。维护两个状态：

- `dp_plus`：当前最后一个元素为正时的最大总代价
- `dp_minus`：当前最后一个元素为负时的最大总代价

每个新元素既可以开启新子数组（正号），也可以延续前一个子数组（取反）。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
