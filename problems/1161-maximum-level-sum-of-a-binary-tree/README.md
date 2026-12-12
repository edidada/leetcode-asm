# 1161. Maximum Level Sum of a Binary Tree

[LeetCode](https://leetcode.com/problems/maximum-level-sum-of-a-binary-tree/)

## 思路

层序遍历（BFS）：队列里放当前层节点，遍历这一层时把子节点追加到队尾，同时累加这一层的节点值。

记录和最大的层号；因为是从第 1 层开始按顺序比较，只有当新的一层严格更大时才更新，天然满足「并列取最小层号」。

节点值可能全为负数，初值取最小整数。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。