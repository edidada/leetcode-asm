# 1110. Delete Nodes And Return Forest

[LeetCode](https://leetcode.com/problems/delete-nodes-and-return-forest/)

## 思路

用布尔表记住要删的值，然后后序遍历 `dfs(node, isRoot)`：

- 节点为空直接返回空；
- 节点要被删：它的两个孩子各自成为新树的根，递归时 `isRoot = true`，自己返回空；
- 节点保留：递归处理孩子并把返回值接回去，若 `isRoot` 为真就把它记进结果。

根节点第一次调用时 `isRoot = true`，删掉的节点位置由父节点接上返回值自然修好。

## 复杂度

- 时间：O(n + k)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。