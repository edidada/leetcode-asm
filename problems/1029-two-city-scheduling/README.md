# 1029. Two City Scheduling

[LeetCode](https://leetcode.com/problems/two-city-scheduling/)

## 思路

每人恰好去一座城市，最终各去 `n/2` 人。设全部去 B 的成本为基准，把某人改派 A 能省下 `cost[i][1] - cost[i][0]`，按这个节省额降序排列，取前 `n/2` 人改派 A 即得最小总成本。排序用下标插入排序。

## 复杂度

- 时间：O(n²)（插入排序；n ≤ 100）
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。