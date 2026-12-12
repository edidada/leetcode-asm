# 3372. Maximize the Number of Target Nodes After Connecting Trees I（GAS 版）

[LeetCode](https://leetcode.com/problems/maximize-the-number-of-target-nodes-after-connecting-trees-i/)

## 思路

连接两棵树后，树 1 中结点 `i` 的目标结点数由两部分组成：

1. 树 1 中与 `i` 距离不超过 `k` 的结点数；
2. 树 2 中与连接点距离不超过 `k-1` 的结点数（连接边占 1 步）。

对树 2 的每个结点做一次 BFS 统计 `k-1` 内的结点数并取最大值；对树 1 的每个结点做一次 BFS 统计 `k` 内的结点数，再加上树 2 的最大值。由于 `n, m <= 1000`，逐个起点 BFS 足够。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n+m)²)
- 空间：O(n+m)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
