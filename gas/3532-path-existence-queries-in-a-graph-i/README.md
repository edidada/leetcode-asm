# 3532. Path Existence Queries in a Graph I（GAS 版）

[LeetCode](https://leetcode.com/problems/path-existence-queries-in-a-graph-i/)

## 思路

本题实现的是带权阈值连通性版本：

- `edges[i] = [u, v, w]` 表示一条权重为 `w` 的无向边；若只有两列则权重为 0；
- `queries[i] = [u, v, limit]` 询问只使用权重不超过 `limit` 的边时，`u` 与 `v` 是否连通；若只有两列则 `limit` 为无穷大。

把边按权重升序排序，把查询按 `limit` 升序排序，然后随着阈值增大逐步用并查集加入边，逐个回答查询。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((E + Q) log(E + Q) + (E + Q) α(n))
- 空间：O(n + E + Q)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
