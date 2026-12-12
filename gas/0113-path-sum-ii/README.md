# 113. Path Sum II

[LeetCode](https://leetcode.com/problems/path-sum-ii/)

## 思路

DFS 回溯。递归时把节点值压入路径栈并累加和，遇到叶子且和等于目标就把整条路径拷进结果缓冲；回溯时深度减一。空树直接返回空结果。

## 复杂度

- 时间 O(n)（每个节点访问一次，回溯拷贝按路径长度），空间 O(n) 输出 + O(h) 栈

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
