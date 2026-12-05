# 2206. Divide Array Into Equal Pairs

[LeetCode](https://leetcode.com/problems/divide-array-into-equal-pairs/)

## 思路

数组能分成若干相等数对，当且仅当每个数值出现的次数都是偶数。使用计数数组的奇偶翻转，最后检查是否全部为 0。

## 复杂度

- 时间：O(n + U)，U 为值域大小
- 空间：O(U)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
