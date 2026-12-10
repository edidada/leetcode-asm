# 222. Count Complete Tree Nodes（GAS 版）

[LeetCode](https://leetcode.com/problems/count-complete-tree-nodes/)

## 思路

递归返回 1 + 左子树结点数 + 右子树结点数。

## GAS 要点

- pushq %rax 暂存左子树结果，回到本层 popq %rdx 相加。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(h)
