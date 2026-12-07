# 2607. Make K-Subarray Sums Equal

[LeetCode](https://leetcode.com/problems/make-k-subarray-sums-equal/)

## 思路

下标相差 `k` 的元素会互相影响，按 `gcd(n, k)` 分组后，每组内的元素最终必须相等。对每组排序并取中位数，组内所有元素到中位数的绝对差之和即该组的最小代价，累加所有组。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
