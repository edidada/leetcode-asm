# 1192. Critical Connections in a Network（GAS 版）

[LeetCode](https://leetcode.com/problems/critical-connections-in-a-network/)

## 思路

「关键连接」就是无向图中的桥。用 Tarjan 算法：

- `disc[u]` 记录 DFS 访问时间戳，`low[u]` 记录子树能回溯到的最小时间戳；
- 对边 `(u, v)`，若 `low[v] > disc[u]`，这条边就是桥；
- 已经访问过的邻居用 `disc[v]` 更新 `low[u]`；
- 跳过父边时按**边编号**跳过，而不是按父节点，这样重边不会被误判成桥。

图用「度数前缀和 + 邻接数组（含边编号）」的 CSR 结构存储，避免链表开销。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(V + E)
- 空间：O(V + E)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。