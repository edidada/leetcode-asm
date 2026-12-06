# 1829. Maximum XOR for Each Query

[LeetCode](https://leetcode.com/problems/maximum-xor-for-each-query/)

## 思路

维护当前所有元素的异或和 `total`。给定 `total`，要使 `total ^ x` 最大且 `x < 2^maximumBit`，只需令 `x = total ^ (2^maximumBit - 1)`，这样每一位都取反。输出该答案后，把 `nums` 末尾元素从异或和中移除，继续下一轮。

## 复杂度

- 时间：O(n)
- 空间：O(1)（返回数组除外）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
