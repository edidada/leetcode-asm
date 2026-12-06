# 1906. Minimum Absolute Difference Queries

[LeetCode](https://leetcode.com/problems/minimum-absolute-difference-queries/)

## 思路

数组元素取值只有 `1..100`。对每个取值 `v`，预处理前缀出现次数
`prefix[v][i]` 表示前 `i` 个元素中 `v` 出现的次数。

对查询 `[l, r]`，用 `prefix[v][r+1] - prefix[v][l]` 判断 `v` 是否在区间内出现。
按 `v` 从小到大扫描 `1..100`，记录上一个出现的值，相邻出现值的差即为候选答案，
取最小值；若区间内只有一个不同值，则答案为 `-1`。

## 复杂度

- 时间：预处理 O(100n)，每次查询 O(100)
- 空间：O(100n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
