# 3593. Minimum Increments to Equalize Leaf Paths（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-increments-to-equalize-leaf-paths/)

## 思路

自底向上做树形 DP。`down[u]` 表示从 `u` 到其子树中叶子的最大路径和（包含 `u` 的 cost）。对每个节点，找出孩子中最大的 `down`；凡是 `down` 小于该最大值的孩子，都需要被提高一次——提高这个孩子节点本身即可同时抬高它子树内的所有路径。答案就是这样的孩子总数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
