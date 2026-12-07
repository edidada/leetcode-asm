# 2932. Maximum Strong Pair XOR I

[LeetCode](https://leetcode.com/problems/maximum-strong-pair-xor-i/)

## 思路

强数对 `(x, y)` 需要满足 `|x - y| <= min(x, y)`。直接枚举所有下标对，对满足条件的数对计算异或并更新答案。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
