# 3148. Maximum Difference Score in a Grid

[LeetCode](https://leetcode.com/problems/maximum-difference-score-in-a-grid/)

## 思路

路径只能向右或向下，因此终点 (r,c) 的可行起点是它左上区域内的任意格子。
对每个终点，用该区域的最小值作为起点可以得到最大差值。用一维数组 `mn[c]`
维护上方各行前缀的最小值，再用 `left` 维护当前行左侧的最小值即可在线计算。

## 复杂度

- 时间：O(mn)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
