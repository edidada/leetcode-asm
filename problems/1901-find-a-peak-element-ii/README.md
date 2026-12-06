# 1901. Find a Peak Element II

[LeetCode](https://leetcode.com/problems/find-a-peak-element-ii/)

## 思路

对列做二分。取中间列，找到该列中的最大值所在行 `r`，比较
`mat[r][mid]` 与左右邻居：

- 若左右都不大于它，则它是峰值，直接返回。
- 若左边更大，说明左半部分一定存在峰值，缩小到左半部分。
- 否则右半部分一定存在峰值，缩小到右半部分。

矩阵边界外的邻居视为 `-1`。返回坐标为静态数组。

## 复杂度

- 时间：O(m log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
