# 3593. Minimum Increments to Equalize Leaf Paths

[LeetCode](https://leetcode.com/problems/minimum-increments-to-equalize-leaf-paths/)

## 思路

自底向上做树形 DP。`down[u]` 表示从 `u` 到其子树中叶子的最大路径和（包含 `u` 的 cost）。对每个节点，找出孩子中最大的 `down`；凡是 `down` 小于该最大值的孩子，都需要被提高一次——提高这个孩子节点本身即可同时抬高它子树内的所有路径。答案就是这样的孩子总数。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
