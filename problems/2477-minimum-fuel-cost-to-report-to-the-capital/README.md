# 2477. Minimum Fuel Cost to Report to the Capital

[LeetCode](https://leetcode.com/problems/minimum-fuel-cost-to-report-to-the-capital/)

## 思路

把道路看成以 0 号城市为根的无向树。先建邻接表，用 BFS 求出每个节点的父节点
和遍历顺序；再按 BFS 逆序自底向上合并子树大小。

对每个非根节点 `u`，从 `u` 出发前往父节点的车辆数为
`ceil(size[u] / seats)`，把该值累加即为最小耗油量。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
