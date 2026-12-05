# 1431. Kids With the Greatest Number of Candies

[LeetCode](https://leetcode.com/problems/kids-with-the-greatest-number-of-candies/)

## 思路

先遍历一遍求出当前最大糖果数 `max`。再对每个孩子，判断 `candies[i] + extraCandies >= max`，成立则结果为 `true`，否则为 `false`。

## 复杂度

- 时间：O(n)
- 空间：O(n)（返回结果）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
