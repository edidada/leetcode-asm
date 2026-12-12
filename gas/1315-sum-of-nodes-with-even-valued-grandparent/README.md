# 1315. Sum of Nodes with Even-Valued Grandparent（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-nodes-with-even-valued-grandparent/)

## 思路

自顶向下 DFS，把两个布尔标记随递归下传：父节点值是否为偶数、祖父节点值是否为偶数。

到达节点时，若「祖父为偶数」则累加自身值；递归子节点时，「祖父标记」用当前节点的父标记，而「父标记」用当前节点是否为偶数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(h) 递归栈
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
