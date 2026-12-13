# 257. Binary Tree Paths

[LeetCode](https://leetcode.com/problems/binary-tree-paths/)

## 思路

DFS 时把节点值按深度压入数组，遇到叶子就格式化整条路径写入静态缓冲区。

## 复杂度

- 时间 O(n * 深度)，空间 O(n)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
