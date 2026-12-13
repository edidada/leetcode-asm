# 435. Non-overlapping Intervals

[LeetCode](https://leetcode.com/problems/non-overlapping-intervals/)

## 思路

按右端点升序排序后贪心：能接上就保留，接不上就删掉计数加一。这是区间调度的经典贪心结论。

## 复杂度

- 时间：O(n^2)（插入排序）
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。