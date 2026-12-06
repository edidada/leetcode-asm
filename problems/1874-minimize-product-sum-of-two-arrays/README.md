# 1874. Minimize Product Sum of Two Arrays

[LeetCode](https://leetcode.com/problems/minimize-product-sum-of-two-arrays/)

## 思路

由排序不等式，当两个数组一个升序、另一个降序时，逐项乘积之和最小。
因此把 `nums1` 升序排序、`nums2` 降序排序（实现中两者都升序排序，
`nums2` 反向取元素），再计算点积。

排序使用原地堆排序，时间 O(n log n)，不依赖 libc。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
