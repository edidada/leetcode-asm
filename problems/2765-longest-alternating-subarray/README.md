# 2765. Longest Alternating Subarray

[LeetCode](https://leetcode.com/problems/longest-alternating-subarray/)

## 思路

交替子数组的相邻差必须依次为 `+1, -1, +1, ...`。枚举每个左端点，向后扩展并维护当前期望的差值，匹配后取反；长度大于 1 时更新答案。若不存在长度为 2 以上的交替子数组，返回 -1。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
