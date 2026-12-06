# 1561. Maximum Number of Coins You Can Get

[LeetCode](https://leetcode.com/problems/maximum-number-of-coins-you-can-get/)

## 思路

把三元组看作：Alice 取最大值、你取中间值、Bob 取最小值。为了让自己拿得最多，
先把牌堆升序排序，把最小的 n/3 堆留给 Bob，然后在剩余部分从 n/3 开始
每隔一个取一个（即每组三元组的第二大值）。

## 复杂度

- 时间：O(n + V)，V = 10000（计数排序值域）
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
