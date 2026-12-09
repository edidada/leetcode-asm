# 3852. Smallest Pair With Different Frequencies

[LeetCode](https://leetcode.com/problems/smallest-pair-with-different-frequencies/)

## 思路

排序后按值分块，`x` 取最小块的取值；再从下一块起按值升序寻找第一个频次与 `f0` 不同的块作为 `y`，找不到就返回 `[-1, -1]`。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
