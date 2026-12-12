# 1302. Deepest Leaves Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/deepest-leaves-sum/)

## 思路

两趟深度优先遍历：

1. 第一趟求树的最大深度 `D`；
2. 第二趟累加所有深度恰为 `D` 的节点值。

也可以一趟 BFS 逐层求和，最后保留的层和即答案，这里用两次递归更省内存。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(h) 递归栈
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
