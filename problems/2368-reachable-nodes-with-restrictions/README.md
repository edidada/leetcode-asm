# 2368. Reachable Nodes With Restrictions

[LeetCode](https://leetcode.com/problems/reachable-nodes-with-restrictions/)

## 思路

由边表建立邻接表（链式前向星：`head`、`next`、`to` 数组），把受限节点标记为不可访问。

然后从节点 0 开始做迭代 DFS，用显式栈避免递归过深，统计能到达的节点数量。受限节点直接视为已访问，不进入栈。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
