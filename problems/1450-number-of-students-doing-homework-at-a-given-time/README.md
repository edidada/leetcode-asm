# 1450. Number of Students Doing Homework at a Given Time

[LeetCode](https://leetcode.com/problems/number-of-students-doing-homework-at-a-given-time/)

## 思路

遍历每个学生，检查 `startTime[i] <= queryTime <= endTime[i]` 是否成立，成立则计数加一。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
