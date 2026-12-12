# 3604. Minimum Time to Reach Destination in Directed Graph（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-time-to-reach-destination-in-directed-graph/)

## 思路

有向边 `[u, v, start, end]` 只能在时刻 `t ∈ [start, end]` 出发，每条边耗时 1，可在任意结点等待。

从结点 0、时刻 0 出发跑 Dijkstra：在结点 `u` 时刻为 `d` 时，经过边 `(u,v,start,end)` 的最早到达时间为

```
depart = max(d, start)
arrive = depart + 1        (仅当 depart <= end)
```

用二叉堆维护 `(距离, 结点)` 并在出堆时丢弃过期条目。由于距离可超过 32 位，内部使用 64 位。题目要求返回数组，因此返回长度为 1 的静态数组，不可达时元素为 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n + E) log E)
- 空间：O(n + E)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
