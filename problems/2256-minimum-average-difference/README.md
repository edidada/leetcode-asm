# 2256. Minimum Average Difference

[LeetCode](https://leetcode.com/problems/minimum-average-difference/)

## 思路

先求总和，再从左往右维护前缀和。对每个下标 `i`：

- 左平均值 = `prefix[i+1] / (i+1)`
- 右平均值 = `(total - prefix[i+1]) / (n - i - 1)`，`i` 是最后一个元素时为 0

取绝对差最小且下标最小的位置。所有和与平均值都用 64 位整数计算。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
