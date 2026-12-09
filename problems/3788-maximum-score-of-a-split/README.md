# 3788. Maximum Score of a Split

[LeetCode](https://leetcode.com/problems/maximum-score-of-a-split/)

## 思路

从右往左预处理 `sufMin[i] = min(nums[i+1..n-1])`，再从左往右累加前缀和，对每个切分点算 `prefixSum(i) - sufMin[i]` 取最大值，全程 64 位。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
