# 1646. Get Maximum in Generated Array

[LeetCode](https://leetcode.com/problems/get-maximum-in-generated-array/)

## 思路

按题目规则递推生成数组：`nums[0] = 0`、`nums[1] = 1`；对 `i >= 2`，偶数下标取 `nums[i/2]`，奇数下标取 `nums[i/2] + nums[i/2+1]`。生成过程中维护最大值。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
