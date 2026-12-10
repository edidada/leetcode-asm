# 1000. Minimum Cost to Merge Stones

[LeetCode](https://leetcode.com/problems/minimum-cost-to-merge-stones/)

## 思路

区间 DP。`dp[i][j]` 表示把 `stones[i..j]` 合并到最少堆数时的最小代价。枚举分割点 `m`，步长为 `k-1`（保证每段都能被合并成整堆）；当区间长度满足 `(len-1) % (k-1) == 0` 时，这一整段还能再合成一堆，要把整段石子总和（前缀和相减）加上。若 `(n-1) % (k-1) != 0` 说明无法最终合成一堆，返回 -1。

## 复杂度

- 时间：O(n^3 / k)
- 空间：O(n^2)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。