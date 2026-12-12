# 3419. Minimize the Maximum Edge Weight of Graph（GAS 版）

[LeetCode](https://leetcode.com/problems/minimize-the-maximum-edge-weight-of-graph/)

## 思路

题意要求所有节点都能到达 0，且每个节点最多保留 `threshold` 条出边。由于
每个节点只要保留一条通向 0 的边就够，`threshold >= 1` 不会成为限制。

把图反向：要求变成“从 0 出发能到达所有节点”。边按权值升序排序后，答案具有
单调性——允许的权值前缀越大越容易连通。于是：

1. 按权值给边排序，用 64 位键 `(w << 20) | index`；
2. 用排序后的顺序建立反图邻接表（每条边记录自己的排序下标）；
3. 二分最小的排序下标 `limit`，判定时从 0 出发 BFS，只走下标 `<= limit`
   的边，统计可达节点数是否等于 `n`。

所有边都试过仍不可达则返回 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n + m) log m)
- 空间：O(n + m)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
