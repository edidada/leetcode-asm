# 2433. Find The Original Array of Prefix Xor

[LeetCode](https://leetcode.com/problems/find-the-original-array-of-prefix-xor/)

## 思路

由前缀异或的定义可得 `arr[0] = pref[0]`，且对 `i > 0` 有 `arr[i] = pref[i] ^ pref[i-1]`。顺序填充静态结果数组即可。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
