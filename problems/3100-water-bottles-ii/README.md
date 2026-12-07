# 3100. Water Bottles II

[LeetCode](https://leetcode.com/problems/water-bottles-ii/)

## 思路

按规则直接模拟。初始喝掉 `numBottles` 瓶，得到同样数量的空瓶。只要空瓶数不少于当前兑换门槛，就用空瓶兑换一瓶，喝完后再得到一个空瓶，同时兑换门槛加一。

## 复杂度

- 时间：O(sqrt(n))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
