# 2439. Minimize Maximum of Array

[LeetCode](https://leetcode.com/problems/minimize-maximum-of-array/)

## 思路

每次操作可以把一个元素的值转移到左边，因此前 `i+1` 个元素的总和可以摊平。答案为所有前缀平均值上取整的最大值：`max(ceil(prefixSum / count))`。使用 64 位前缀和避免溢出。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
