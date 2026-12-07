# 2616. Minimize the Maximum Difference of Pairs

[LeetCode](https://leetcode.com/problems/minimize-the-maximum-difference-of-pairs/)

## 思路

排序后二分最大差值 `d`。检查时贪心扫描：若 `nums[i+1] - nums[i] <= d` 就选这一对并跳过两个元素，否则只跳过 `nums[i]`。能选出至少 `p` 对则 `d` 可行。

## 复杂度

- 时间：O(n log n + n log V)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
