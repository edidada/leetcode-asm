# 2497. Maximum Star Sum of a Graph

[LeetCode](https://leetcode.com/problems/maximum-star-sum-of-a-graph/)

## 思路

对每个节点分别计算以它为中心的星和。由于负值邻居只会让星和变小，只需考虑
正值邻居，并从中取至多 `k` 个最大的。

实现上使用邻接表，并在每个中心节点处用一个大小为 `k` 的小根堆筛选最大的
正值邻居；最后加上中心节点自身的值，更新全局答案。

## 复杂度

- 时间：O(n + m log k)
- 空间：O(n + m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
