# 1043. Partition Array for Maximum Sum

[LeetCode](https://leetcode.com/problems/partition-array-for-maximum-sum/)

## 思路

`dp[i]` 表示前 `i` 个元素的最大和。枚举最后一段的长度 `len = 1..k`，这一段会被整体替换成段内最大值：

`dp[i] = max{ dp[i-len] + len · max(arr[i-len .. i-1]) }`

枚举 `len` 递增时顺手维护段内最大值，整体 O(n·k)。

## 复杂度

- 时间：O(n·k)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。