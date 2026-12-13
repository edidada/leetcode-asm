# 802. Find Eventual Safe States

[LeetCode](https://leetcode.com/problems/find-eventual-safe-states/)

## 思路

三色 DFS：0 未访问、1 正在访问（在递归栈上）、2 确认安全。遇到状态 1 说明构成环，整条搜索路径上的节点都不安全；成功遍历完所有出边的节点标记为 2。最后按编号升序收集状态为 2 的节点。

## 复杂度

- 时间 O(V+E)，空间 O(V)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
