# 3492. Maximum Containers on a Ship

[LeetCode](https://leetcode.com/problems/maximum-containers-on-a-ship/)

## 思路

船上共有 `n × n` 个位置，每个集装箱重量为 `w`。因此答案受两个条件限制：位置数 `n²` 与重量上限 `maxWeight / w`，取较小值即可。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
