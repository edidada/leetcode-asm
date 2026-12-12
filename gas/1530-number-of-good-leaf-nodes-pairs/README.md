# 1530. Number of Good Leaf Nodes Pairs（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-good-leaf-nodes-pairs/)

## 思路

后序 DFS。每个节点向父节点返回"本子树内所有叶子的深度列表"（深度相对当前节点，且不超过 `distance`，更深的对答案无贡献，直接丢弃）。

对内部节点：

- 递归得到左、右子树的深度列表 `A`、`B`；
- 跨子树点对距离为 `A[i] + B[j] + 2`，不超过 `distance` 就计入答案；
- 合并时把 `A`、`B` 的所有深度 `+1` 后写回，作为本节点的返回列表。

`distance <= 10`，列表长度至多 11，无需动态内存。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n × distance²)
- 空间：O(n)（递归栈）

参数说明：`root` 结构体偏移 `left=8`、`right=16`。

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
