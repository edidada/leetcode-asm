# 1080. Insufficient Nodes in Root to Leaf Paths（GAS 版）

[LeetCode](https://leetcode.com/problems/insufficient-nodes-in-root-to-leaf-paths/)

## 思路

定义 `dfs(node, remain)`：走到这个节点时，还需要再累加 `remain` 才能让路径和不小于 `limit`。

- 空节点直接返回空；
- 叶子节点：`val >= remain` 就保留，否则剪掉；
- 内部节点：先把 `remain` 减去当前值，递归处理两个孩子；处理完如果两个都空了，说明经过它的所有路径都不够，它自己也要剪掉。

后序遍历天然满足"先剪子树，再判自己"。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(h) 递归栈

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。