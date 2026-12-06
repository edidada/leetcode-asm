# 1788. Maximize the Beauty of the Garden

[LeetCode](https://leetcode.com/problems/maximize-the-beauty-of-the-garden/)

## 思路

合法花园要求首尾花朵的美丽值相同。花园内部的负数花朵可以全部移除，所以内部贡献只取正数。
记录每种值第一次出现时的正数前缀和 `Q`，之后再次遇到值 `v` 时，以这两个位置为端点的
最大美丽值为 `P - Q + 2v`，其中 `P` 是当前的正数前缀和。扫描时维护最大值即可。

## 复杂度

- 时间：O(n + V)（V 为值域 20001）
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
