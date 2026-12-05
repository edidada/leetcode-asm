# 2399. Check Distances Between Same Letters

[LeetCode](https://leetcode.com/problems/check-distances-between-same-letters/)

## 思路

用长度 26 的数组记录每个字母第一次出现的下标（初始为 -1）。再次遇到同一个字母时，计算中间间隔 `second - first - 1`，与 `distance[letter]` 比较；全部匹配则返回 `true`。只出现一次的字母不参与检查。

## 复杂度

- 时间：O(n)
- 空间：O(1)（固定 26 个下标）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
