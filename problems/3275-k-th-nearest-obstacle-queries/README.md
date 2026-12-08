# 3275. K-th Nearest Obstacle Queries

[LeetCode](https://leetcode.com/problems/k-th-nearest-obstacle-queries/)

## 思路

按顺序处理查询。维护一个大小为 k 的大顶堆，存放目前最近的 k 个距离平方。
堆顶即第 k 近的距离；不足 k 个时答案记为 -1。若新距离比堆顶更近，则替换
堆顶并下滤。

## 复杂度

- 时间：O(q log k)
- 空间：O(k + q)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
