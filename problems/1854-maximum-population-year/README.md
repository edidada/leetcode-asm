# 1854. Maximum Population Year

[LeetCode](https://leetcode.com/problems/maximum-population-year/)

## 思路

年份范围固定为 1950 到 2050。对每条日志，在出生年位置 `+1`，在死亡年位置 `-1`
（死亡年不计入人口）。然后从 1950 到 2050 做前缀和，记录人口最大值；由于按年份
从小到大扫描且只在严格更大时更新，得到的就是人口最多的最早年份。

## 复杂度

- 时间：O(n + 101)
- 空间：O(1)，固定 102 个差分槽位

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
