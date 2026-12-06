# 1608. Special Array With X Elements Greater Than or Equal X

[LeetCode](https://leetcode.com/problems/special-array-with-x-elements-greater-than-or-equal-x/)

## 思路

枚举 `x`（0 到 n），统计数组中大于等于 `x` 的元素个数。若个数恰好等于 `x`，则 `x` 就是答案；否则返回 -1。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
