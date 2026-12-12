# 1026. Maximum Difference Between Node and Ancestor（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-difference-between-node-and-ancestor/)

## 思路

DFS 时把从根到当前节点路径上的最小值和最大值一起往下传。每到一层就用「当前最大值 - 当前最小值」尝试更新答案，再带着更新后的极值递归左右子树。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(节点数)
- 空间：O(树高)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。