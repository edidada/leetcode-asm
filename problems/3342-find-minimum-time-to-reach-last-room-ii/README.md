# 3342. Find Minimum Time to Reach Last Room II

[LeetCode](https://leetcode.com/problems/find-minimum-time-to-reach-last-room-ii/)

## 思路

移动耗时按步数交替为 1、2 秒。每走一步 `(r+c)` 的奇偶性都会翻转，因此进入格子 `(nr,nc)` 的耗时只与目标坐标的奇偶性有关：`nr+nc` 为奇数时加 1，为偶数时加 2。用带二叉堆的 Dijkstra 在 `n×m` 的网格上求最短路。

## 复杂度

- 时间：O(nm log(nm))
- 空间：O(nm)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
