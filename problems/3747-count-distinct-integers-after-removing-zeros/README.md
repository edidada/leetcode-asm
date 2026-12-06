# 3747. Count Distinct Integers After Removing Zeros

[LeetCode](https://leetcode.com/problems/count-distinct-integers-after-removing-zeros/)

## 思路

去零后的结果恰好是不含 0 的正整数，因此答案是 ≤ n 且十进制不含 0 的整数个数（按位计数）。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
