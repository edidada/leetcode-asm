# 1800. Maximum Ascending Subarray Sum

[LeetCode](https://leetcode.com/problems/maximum-ascending-subarray-sum/)

## 思路

顺序扫描数组，维护以当前元素结尾的递增子数组最大和。若当前元素大于前一个元素，
则尝试累加；但如果累加后的和反而小于当前元素（此前段为负数），则以当前元素重新
开始一段。否则（不递增）也以当前元素重新开始。每步用当前值更新答案。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
