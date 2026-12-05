# 1413. Minimum Value to Get Positive Step by Step Sum

[LeetCode](https://leetcode.com/problems/minimum-value-to-get-positive-step-by-step-sum/)

## 思路

从 `startValue` 出发依次累加数组元素，任意时刻的累加和都必须大于 0。记录前缀和的最小值 `minPrefix`，则 `startValue + minPrefix >= 1`，即 `startValue >= 1 - minPrefix`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
