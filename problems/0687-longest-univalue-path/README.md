# 687. Longest Univalue Path

[LeetCode](https://leetcode.com/problems/longest-univalue-path/)

## 思路

后序遍历。`dfs(node)` 返回以 node 为起点、向下延伸的同值路径长度（边数）：

- 递归求左右子树的向下长度，只有 `node->val` 与子节点相等时才保留，否则清零
- 以 node 为「拐点」的路径长度为左右向下长度之和，用它更新全局最大值
- 向上返回的是左右中较大者加一（只能选一侧继续走）

## 复杂度

- 时间：O(n)
- 空间：O(h)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
