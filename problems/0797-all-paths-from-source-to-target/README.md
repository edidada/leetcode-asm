# 797. All Paths From Source to Target

[LeetCode](https://leetcode.com/problems/all-paths-from-source-to-target/)

## 思路

在 DAG 上做 DFS，把经过的结点写进定长路径数组；走到 `n-1` 时把当前路径复制一份放进结果。

## 复杂度

- 时间：O(路径数量×n)
- 空间：O(n) 递归 + 结果

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
