# 3917. Count Indices With Opposite Parity

[LeetCode](https://leetcode.com/problems/count-indices-with-opposite-parity/)

## 思路

先统计整个数组的偶数与奇数个数；再从前往后扫描，每经过一个元素就把它从对应奇偶的计数里扣掉，`answer[i]` 就是另一类奇偶在 `i` 之后剩余的个数。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
