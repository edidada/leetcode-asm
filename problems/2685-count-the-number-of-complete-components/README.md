# 2685. Count the Number of Complete Components

[LeetCode](https://leetcode.com/problems/count-the-number-of-complete-components/)

## 思路

用并查集合并所有边。合并完成后统计每个连通分量的：

- 顶点数 `v`（每个结点 `find` 一次后累加到根）；
- 边数 `e`（每条边 `find` 一次后累加到根）。

完全分量满足 `e = v * (v - 1) / 2`，统计满足条件的分量个数。

## 复杂度

- 时间：O((n + m) α(n))
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
