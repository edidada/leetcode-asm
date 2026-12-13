# 523. Continuous Subarray Sum

[LeetCode](https://leetcode.com/problems/continuous-subarray-sum/)

## 思路

前缀和取模 k：若两个下标的前缀余数相同，中间这段和就是 k 的倍数；用哈希表记录每个余数最早出现的下标，长度至少为 2 即可返回真。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。