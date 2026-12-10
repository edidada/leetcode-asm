# 764. Largest Plus Sign

[LeetCode](https://leetcode.com/problems/largest-plus-sign/)

## 思路

先把雷格置 0、其余置 1；然后分别从左、右、上、下四个方向做一次"当前格 = min(当前格, 邻居 + 1)"的 DP。四遍之后每格的值就是以其为中心的十字最大臂长，取全局最大值返回。

## 复杂度

- 时间：O(n^2)
- 空间：O(n^2)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。