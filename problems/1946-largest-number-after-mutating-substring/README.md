# 1946. Largest Number After Mutating Substring

[LeetCode](https://leetcode.com/problems/largest-number-after-mutating-substring/)

## 思路

为了让字典序最大，应尽量让高位变大。从左到右找到第一个满足 `change[d] > d` 的位置作为替换区间的起点，然后：

- 只要 `change[d] >= d` 就继续替换（相等时替换不会变差，还可能遇到更靠后的提升）；
- 一旦 `change[d] < d`，说明再替换会让数字变小，立即停止。

替换区间必须连续，所以确定起点后不能跳过中间变小的位置。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
