# 191. Number of 1 Bits

[LeetCode](https://leetcode.com/problems/number-of-1-bits/)

## 思路

n &= n - 1 每次消掉最低位的 1，统计执行次数。

## 复杂度

- 时间：O(k)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
