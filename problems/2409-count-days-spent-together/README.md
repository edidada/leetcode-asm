# 2409. Count Days Spent Together

[LeetCode](https://leetcode.com/problems/count-days-spent-together/)

## 思路

把每个 `"MM-DD"` 日期转换成一年中的第几天（按非闰年计算），得到 Alice 和 Bob 各自的时间区间。两人的共同时间为两个区间的交集，长度为 `max(0, min(leave) - max(arrive) + 1)`。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
