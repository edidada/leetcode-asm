# 2233. Maximum Product After K Increments

[LeetCode](https://leetcode.com/problems/maximum-product-after-k-increments/)

## 思路

要让乘积最大，每次都应该给当前最小的元素加一。用小顶堆维护数组，重复
`k` 次「取出堆顶、加一、下沉」，最后对 `1e9+7` 取模求乘积。乘积用 64 位
中间量计算，避免溢出。

## 复杂度

- 时间：O((n + k) log n)
- 空间：O(n)（堆的静态缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
