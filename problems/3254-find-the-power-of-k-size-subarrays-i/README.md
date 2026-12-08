# 3254. Find the Power of K-Size Subarrays I

[LeetCode](https://leetcode.com/problems/find-the-power-of-k-size-subarrays-i/)

## 思路

一个长度为 `k` 的子数组有定义当且仅当它严格连续递增，即对每个
`j` 都有 `nums[start+j] = nums[start+j-1] + 1`。

- 若满足，power 就是子数组最大值，也就是最后一个元素；
- 否则 power 为 `-1`。

本题数据范围较小，直接枚举每个窗口并逐对检查即可。

## 复杂度

- 时间：O((n - k + 1) * k)
- 空间：O(n - k + 1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
