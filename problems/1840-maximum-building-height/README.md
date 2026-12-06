# 1840. Maximum Building Height

[LeetCode](https://leetcode.com/problems/maximum-building-height/)

## 思路

把 `(1, 0)` 和 `(n, n-1)` 作为虚拟限制加入，按位置排序并按位置去重（同位置保留最小高度）。然后从左到右令 `h[i] = min(h[i], h[i-1] + d)`，再从右到左令 `h[i] = min(h[i], h[i+1] + d)`，得到每个限制位置的实际最大高度。最后在相邻两个限制之间，峰值高度为 `(d + h[i] + h[i+1]) / 2`，取所有位置与峰值的最大值。

## 复杂度

- 时间：O(m log m)
- 空间：O(m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
