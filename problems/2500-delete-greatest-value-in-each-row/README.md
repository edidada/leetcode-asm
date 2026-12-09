# 2500. Delete Greatest Value in Each Row

[LeetCode](https://leetcode.com/problems/delete-greatest-value-in-each-row/)

## 思路

每轮删除相当于取每行当前最大值；先把每行降序排好，于是第 j 轮的最大值就是各行的第 j 个元素。逐列求各行最大值并累加即可。

## 复杂度

- 时间：O(m * n^2)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
