# 2016. Maximum Difference Between Increasing Elements

[LeetCode](https://leetcode.com/problems/maximum-difference-between-increasing-elements/)

## 思路

从左往右扫描，维护已经见过的最小值 `min`。
对当前元素 `nums[i]`，若它大于 `min`，用 `nums[i] - min` 更新答案；
否则用它更新最小值。答案初值为 -1，自然表示不存在满足条件的下标对。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
