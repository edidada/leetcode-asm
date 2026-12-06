# 1686. Stone Game VI

[LeetCode](https://leetcode.com/problems/stone-game-vi/)

## 思路

对每个石头计算 `a[i] + b[i]`，按该值从大到小排序。双方都采用最优策略时，会按这个顺序轮流拿石头：

- Alice 拿第 0、2、4... 个，得分为这些石头的 `a[i]` 之和；
- Bob 拿第 1、3、5... 个，得分为这些石头的 `b[i]` 之和。

比较两人得分，Alice 高返回 1，相等返回 0，否则返回 -1。相等和内部顺序不影响结果。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
