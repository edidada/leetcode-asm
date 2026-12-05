# 169. Majority Element

[LeetCode](https://leetcode.com/problems/majority-element/)

## 思路

Boyer-Moore 投票算法：候选元素与计数器，不同元素互相抵消，最终剩下的就是多数元素。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
