# 3190. Find Minimum Operations to Make All Elements Divisible by Three

[LeetCode](https://leetcode.com/problems/find-minimum-operations-to-make-all-elements-divisible-by-three/)

## 思路

对一个元素加一或减一总能使其被 3 整除（只差 1）。因此答案就是不能被 3 整除的元素个数。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
