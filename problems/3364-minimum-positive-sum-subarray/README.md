# 3364. Minimum Positive Sum Subarray

[LeetCode](https://leetcode.com/problems/minimum-positive-sum-subarray/)

## 思路

枚举子数组起点，再向后枚举长度；维护窗口和，当长度落在 [l, r]
且和为正时更新最小值。若始终没有正和子数组则返回 -1。

## 复杂度

- 时间：O(n · r)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
