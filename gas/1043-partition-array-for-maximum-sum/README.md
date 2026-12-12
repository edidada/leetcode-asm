# 1043. Partition Array for Maximum Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/partition-array-for-maximum-sum/)

## 思路

`dp[i]` 表示前 `i` 个元素的最大和。枚举最后一段的长度 `len = 1..k`，这一段会被整体替换成段内最大值：

`dp[i] = max{ dp[i-len] + len · max(arr[i-len .. i-1]) }`

枚举 `len` 递增时顺手维护段内最大值，整体 O(n·k)。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n·k)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。