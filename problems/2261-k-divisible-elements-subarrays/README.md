# 2261. K Divisible Elements Subarrays

[LeetCode](https://leetcode.com/problems/k-divisible-elements-subarrays/)

## 思路

枚举所有子数组。用前缀和快速得到子数组中能被 `p` 整除的元素个数，只保留个数
不超过 `k` 的子数组。把子数组的值序列做 64 位多项式哈希，放入开放寻址哈希表，
用哈希值加长度判重。

## 复杂度

- 时间：O(n²)
- 空间：O(n²)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
