# 2335. Minimum Amount of Time to Fill Cups

[LeetCode](https://leetcode.com/problems/minimum-amount-of-time-to-fill-cups/)

## 思路

每秒最多接两杯且必须是不同种类。设总杯数为 `sum`、最大单种杯数为 `max`，则答案为 `max(max, ceil(sum / 2))`：最大的一堆可能需要单独逐个处理，其余情况下每次两杯即可。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
