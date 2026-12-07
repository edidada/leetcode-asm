# 3119. Maximum Number of Potholes That Can Be Fixed

[LeetCode](https://leetcode.com/problems/maximum-number-of-potholes-that-can-be-fixed/)

## 思路

修复一段长度为 t 的连续坑洞需要 t+1 的预算，越长的段平摊固定开销后越划算。
先统计每种长度的连续 `x` 段数量，再从最长段开始贪心修复；预算不足以整段修复时，
把剩下的段看成少一个坑洞的段继续处理。

## 复杂度

- 时间：O(n + L)，L 为最长连续坑洞段长度
- 空间：O(L)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
