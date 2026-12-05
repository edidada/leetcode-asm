# 1422. Maximum Score After Splitting a String

[LeetCode](https://leetcode.com/problems/maximum-score-after-splitting-a-string/)

## 思路

把字符串在某个位置切成左右两段，得分等于左段 `'0'` 的个数加右段 `'1'` 的个数。先统计 `'1'` 总数，再从左到右移动分割点，维护左侧零个数和右侧一个数，取所有分割点的最大得分。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
