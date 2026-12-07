# 3173. Bitwise OR of Adjacent Elements

[LeetCode](https://leetcode.com/problems/bitwise-or-of-adjacent-elements/)

## 思路

结果数组长度为 `n-1`，第 i 个元素就是 `nums[i] | nums[i+1]`，顺序计算即可。

## 复杂度

- 时间：O(n)
- 空间：O(n)（结果数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
