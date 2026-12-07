# 2583. Kth Largest Sum in a Binary Tree

[LeetCode](https://leetcode.com/problems/kth-largest-sum-in-a-binary-tree/)

## 思路

用队列做 BFS，按层遍历二叉树并累加每层节点值，得到所有层和。

把层和升序排序后，第 `k` 大的层和就是 `sums[层数 - k]`；若层数不足 `k`，返回 `-1`。

## 复杂度

- 时间：O(n + L log L)，L 为层数
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
