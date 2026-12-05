# 1313. Decompress Run-Length Encoded List

[LeetCode](https://leetcode.com/problems/decompress-run-length-encoded-list/)

## 思路

每两个元素构成一组 `(freq, val)`。按顺序把 `val` 重复 `freq` 次写入静态结果数组，同时累加输出长度，最后写回 `returnSize`。

## 复杂度

- 时间：O(n + 解压后长度)
- 空间：O(解压后长度)（静态结果数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
