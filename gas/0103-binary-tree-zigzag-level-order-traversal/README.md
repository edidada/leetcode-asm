# 103. Binary Tree Zigzag Level Order Traversal

[LeetCode](https://leetcode.com/problems/binary-tree-zigzag-level-order-traversal/)

## 思路

BFS 分层 + 奇偶层就地反转。按层收集节点值后，若当前层序号为奇数就把该行首尾对调；子节点仍按左、右顺序入队，保证下一层顺序正确。

## 复杂度

- 时间 O(n)（每个节点访问一次，回溯拷贝按路径长度），空间 O(n) 输出 + O(h) 栈

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
