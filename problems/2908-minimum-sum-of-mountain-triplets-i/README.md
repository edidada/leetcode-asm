# 2908. Minimum Sum of Mountain Triplets I

[LeetCode](https://leetcode.com/problems/minimum-sum-of-mountain-triplets-i/)

## 思路

枚举所有 `i < j < k`，判断是否满足 `nums[i] < nums[j]` 且 `nums[k] < nums[j]`。满足时用三者之和更新最小值；若不存在这样的三元组，返回 -1。

## 复杂度

- 时间：O(n³)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
