# 1122. Relative Sort Array

[LeetCode](https://leetcode.com/problems/relative-sort-array/)

## 思路

先用计数数组统计 `arr1` 中每个值出现的次数，然后按 `arr2` 的顺序依次输出对应个数的元素；最后从 0 到 1000 扫描计数数组，把剩余元素按升序输出。

## 复杂度

- 时间：O(n + m + V)，其中 V = 1001
- 空间：O(V + n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
