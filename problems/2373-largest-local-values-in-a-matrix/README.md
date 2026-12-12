# 2373. Largest Local Values in a Matrix

[LeetCode](https://leetcode.com/problems/largest-local-values-in-a-matrix/)

## 思路

输出矩阵大小为 (n-2)x(n-2)；对每个中心位置暴力扫描其 3x3 邻域取最大值填入即可，n<=100 完全够快。

## 复杂度

- 时间：O(n^2)
- 空间：O(n^2)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
