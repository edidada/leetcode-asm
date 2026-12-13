# 872. Leaf-Similar Trees

[LeetCode](https://leetcode.com/problems/leaf-similar-trees/)

## 思路

对两棵树分别做 DFS，把所有叶子节点的值按从左到右的顺序收集到数组里，然后逐项比较。两个序列长度相同且每一位相等才算叶子相似。

## 复杂度

- 时间 O(n+m)，空间 O(n+m)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
