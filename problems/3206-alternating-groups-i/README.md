# 3206. Alternating Groups I

[LeetCode](https://leetcode.com/problems/alternating-groups-i/)

## 思路

把数组视为环，枚举每个起点 `i`，检查 `colors[i]`、`colors[i+1]`、`colors[i+2]`（下标对 n 取模）是否两两不同，统计满足条件的窗口数。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
