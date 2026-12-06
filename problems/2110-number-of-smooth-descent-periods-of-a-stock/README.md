# 2110. Number of Smooth Descent Periods of a Stock

[LeetCode](https://leetcode.com/problems/number-of-smooth-descent-periods-of-a-stock/)

## 思路

平滑下降段要求相邻价格恰好递减 1。扫描数组，维护当前连续下降段的长度 `L`；每当连续性中断，就把 `L*(L+1)/2` 累加到答案，然后重新开始计数。结果用 64 位保存。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
