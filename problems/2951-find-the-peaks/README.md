# 2951. Find the Peaks

[LeetCode](https://leetcode.com/problems/find-the-peaks/)

## 思路

峰值定义为严格大于左右相邻元素的内部下标。遍历 `1..n-2`，同时比较 `mountain[i]` 与 `mountain[i-1]`、`mountain[i+1]`，满足条件就把下标写入静态结果数组。

## 复杂度

- 时间：O(n)
- 空间：O(结果数量)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
