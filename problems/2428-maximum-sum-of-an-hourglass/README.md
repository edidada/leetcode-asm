# 2428. Maximum Sum of an Hourglass

[LeetCode](https://leetcode.com/problems/maximum-sum-of-an-hourglass/)

## 思路

枚举每个 3x3 子矩阵，按沙漏形状累加：第一行三格、第二行中间一格、第三行三格，取所有沙漏和的最大值。最大值初值设为 `INT_MIN` 以兼容负数。

## 复杂度

- 时间：O(m · n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
