# 3285. Find Indices of Stable Mountains

[LeetCode](https://leetcode.com/problems/find-indices-of-stable-mountains/)

## 思路

从下标 1 开始遍历，若前一座山的高度 `height[i-1]` 严格大于 `threshold`，则把 `i` 加入结果。结果存放在静态数组中。

## 复杂度

- 时间：O(n)
- 空间：O(n)（静态结果数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
