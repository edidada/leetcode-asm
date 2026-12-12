# 106. Construct Binary Tree from Inorder and Postorder Traversal

[LeetCode](https://leetcode.com/problems/construct-binary-tree-from-inorder-and-postorder-traversal/)

## 思路

递归建树。后序末元素是根，在中序里定位后切成左右两段：后序左段 `[ps, ps+leftLen-1]`、右段 `[ps+leftLen, pe-1]`（中序、后序都用闭区间，空区间判定为 `is > ie`）。测试里用中序与后序重新遍历比对。

## 复杂度

- 时间 O(n) 至 O(n·h)，空间 O(h) 递归栈或 O(|t|) DP

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
