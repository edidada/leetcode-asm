# 3468. Find the Number of Copy Arrays

[LeetCode](https://leetcode.com/problems/find-the-number-of-copy-arrays/)

## 思路

由条件 `copy[i] - copy[i-1] = original[i] - original[i-1]` 可知

`copy[i] = copy[0] + original[i] - original[0]`

因此每个 `bounds[i]` 都把 `copy[0]` 限制在一个区间内。求所有区间的交集，交集大小就是答案。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
