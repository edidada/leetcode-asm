# 3005. Count Elements With Maximum Frequency

[LeetCode](https://leetcode.com/problems/count-elements-with-maximum-frequency/)

## 思路

先统计每个数值的出现次数，并记录最大频次；再遍历计数数组，把所有等于最大频次的次数累加。答案就是出现次数最多的那些元素的个数。

## 复杂度

- 时间：O(n + 100)
- 空间：O(100)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
