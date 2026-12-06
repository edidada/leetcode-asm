# 1905. Count Sub Islands

[LeetCode](https://leetcode.com/problems/count-sub-islands/)

## 思路

遍历 `grid2` 中的每个格子。遇到尚未访问的陆地时，从该格开始做一次 DFS，
收集整个岛屿。DFS 过程中检查岛屿的每个格子在 `grid1` 中是否也是陆地，
只要有一个不是，这个岛屿就不是子岛。

使用静态 `visited` 数组和显式栈保存待访问格子，避免递归过深。
统计所有格子在 `grid1` 中也都是陆地的 `grid2` 岛屿数量。

## 复杂度

- 时间：O(m · n)
- 空间：O(m · n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
