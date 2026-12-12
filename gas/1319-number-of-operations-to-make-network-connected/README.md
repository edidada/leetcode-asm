# 1319. Number of Operations to Make Network Connected（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-operations-to-make-network-connected/)

## 思路

把线缆看成无向图的边，一条多余边可以「拆掉」再去连接两个不同的连通块，因此最小操作数 = 连通分量数 - 1。

必要条件：边数 ≥ `n - 1`，否则一定无法连通，直接返回 -1。

用并查集合并所有边，最后统计根数量即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + e)
- 空间：O(n)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
