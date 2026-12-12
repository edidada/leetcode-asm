# 3244. Shortest Distance After Road Addition Queries II（GAS 版）

[LeetCode](https://leetcode.com/problems/shortest-distance-after-road-addition-queries-ii/)

## 思路

由于每次只新增有向边、且边都指向更大的编号，最短路只会变短。
维护数组 `nxt[x]` 表示从 `x` 出发可以跳到的下一个仍然保留的城市，
初始 `nxt[x] = x + 1`，答案初值为 `n - 1`。

对于查询 `u -> v`：

- 如果 `nxt[u] < v`，说明这条边能跳过一些中间城市；
- 从 `node = nxt[u]` 开始，只要 `node < v`，就删除 `node`
  （把 `nxt[node]` 设为 -1），答案减一，并跳到原来的 `nxt[node]`；
- 最后令 `nxt[u] = v` 并记录答案。

每个城市最多被删除一次，因此总复杂度是均摊线性的。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + queriesSize)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
