# 576. Out of Boundary Paths

[LeetCode](https://leetcode.com/problems/out-of-boundary-paths/)

## 思路

两张 `m*n` 静态表做滚动 DP：`a` 表示当前时刻落在格内的路径数。每一步遍历所有格子，把值向上下左右四个方向传播，越界的部分累加到答案；格内目标位置加上后对 1e9+7 取模，然后交换两张表。

## 复杂度

- 时间：O(maxMove*m*n)
- 空间：O(m*n) 两张静态表

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
