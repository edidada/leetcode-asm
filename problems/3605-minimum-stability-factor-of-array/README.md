# 3605. Minimum Stability Factor of Array

[LeetCode](https://leetcode.com/problems/minimum-stability-factor-of-array/)

## 思路

稳定性因子是“gcd ≥ 2 的最长子数组”的长度。允许修改至多 `maxC` 个元素，把被修改的元素改成 1 就能破坏所有包含它的稳定子数组。

二分答案 `d`，判断能否让所有长度 `d+1` 的稳定子数组都被破坏：

1. 用 gcd 稀疏表 O(1) 求出每个长度 `d+1` 窗口的 gcd；
2. 从左到右扫描窗口。若窗口 gcd ≥ 2 且还没有被修改点覆盖，就在窗口右端点修改（区间选点贪心，最优）；
3. 修改次数超过 `maxC` 即不可行。

二分最小的可行 `L = d+1`，答案为 `L-1`。

## 复杂度

- 时间：O(n log n · log A)（建表 O(n log n)，二分 log n 次，每次 O(n)）
- 空间：O(n log n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
