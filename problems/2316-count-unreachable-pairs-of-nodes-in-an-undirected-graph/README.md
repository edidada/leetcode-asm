# 2316. Count Unreachable Pairs of Nodes in an Undirected Graph

[LeetCode](https://leetcode.com/problems/count-unreachable-pairs-of-nodes-in-an-undirected-graph/)

## 思路

用并查集把所有边连接起来，得到若干个连通分量。

设当前分量大小为 `s`，还有 `rest` 个节点未处理。这个分量与其余分量之间的不可达点对数为：

```text
s * (rest - s)
```

依次累加每个分量即可。答案可能很大，使用 64 位整数。

## 复杂度

- 时间：O(n + m α(n))
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
