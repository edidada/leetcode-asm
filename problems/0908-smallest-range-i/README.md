# 908. Smallest Range I

[LeetCode](https://leetcode.com/problems/smallest-range-i/)

## 思路

答案为 max(0, (max - min) - 2 * k)。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
