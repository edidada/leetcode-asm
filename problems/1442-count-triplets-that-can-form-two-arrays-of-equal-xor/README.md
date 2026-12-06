# 1442. Count Triplets That Can Form Two Arrays of Equal XOR

[LeetCode](https://leetcode.com/problems/count-triplets-that-can-form-two-arrays-of-equal-xor/)

## 思路

固定左端点 i，向后枚举右端点 k 并维护区间异或。若 `arr[i] ^ ... ^ arr[k] == 0`，
则区间内任意切分点 j 都能让两侧异或相等，共 `k - i` 种，累加即可。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
