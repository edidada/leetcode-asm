# 2374. Node With Highest Edge Score

[LeetCode](https://leetcode.com/problems/node-with-highest-edge-score/)

## 思路

按定义累加：`edges[j] == i` 时把下标 `j` 加到 `score[i]`。因为边数最多 `10^5`，分数可达 `10^10`，需要使用 64 位数组。

最后扫描一遍取最大分数；分数相同时取下标更小的节点（只在严格更大时更新即可）。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
