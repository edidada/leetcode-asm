# 3367. Maximize Sum of Weights after Edge Removals（GAS 版）

[LeetCode](https://leetcode.com/problems/maximize-sum-of-weights-after-edge-removals/)

## 思路

树形 DP。以 0 为根，对结点 `u` 定义：

- `dp0[u]`：不保留父边时，子树内最大权值和，`u` 最多保留 `k` 条子边；
- `dp1[u]`：保留父边时，子树内最大权值和，`u` 最多保留 `k-1` 条子边。

先假设所有子边都断开，累加 `dp0[child]`。保留子边 `(u,v,w)` 的额外收益为 `w + dp1[v] - dp0[v]`。在所有正收益中取最大的前 `k` 个得到 `dp0[u]`，取前 `k-1` 个得到 `dp1[u]`。答案为 `dp0[0]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
