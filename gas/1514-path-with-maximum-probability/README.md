# 1514. Path with Maximum Probability（GAS 版）

[LeetCode](https://leetcode.com/problems/path-with-maximum-probability/)

## 思路

把"路径概率"看成乘法权重的单源最长路：`dist[v] = max(dist[v], dist[u] * p)`，`dist[start] = 1.0`。

建无向邻接表后跑 SPFA（用队列反复松弛），因为是最大化，收敛后 `dist[end]` 即为答案；不可达时为 `0.0`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：SPFA 均摊 O(E)，最坏 O(VE)
- 空间：O(V + E)

参数说明：`succProb` 在 `r8`，`start_node`/`end_node` 在 `[rbp+16]`/`[rbp+24]`；返回值放在 `xmm0`。

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
