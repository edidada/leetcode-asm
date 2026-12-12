# 3759. Count Elements With at Least K Greater Values

[LeetCode](https://leetcode.com/problems/count-elements-with-at-least-k-greater-values/)

## 思路

升序排序后相同值连成块。对块 `[i, j)`，比它严格更大的元素个数是 `n - j`，若 `n - j >= k` 则整块都合格，累加块长。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
