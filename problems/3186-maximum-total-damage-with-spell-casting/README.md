# 3186. Maximum Total Damage With Spell Casting

[LeetCode](https://leetcode.com/problems/maximum-total-damage-with-spell-casting/)

## 思路

先排序并按相同伤害值分组。选择伤害值 x 后，x-2 到 x+2 的组都不能再选，因此 DP 转移为：

`dp[i] = max(dp[i-1], 组 i 的总伤害 + 满足值 <= x-3 的最大 dp)`

用双指针维护可选的较早组，复杂度为 O(n log n)。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
