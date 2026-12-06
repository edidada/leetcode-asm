# 2044. Count Number of Maximum Bitwise-OR Subsets

[LeetCode](https://leetcode.com/problems/count-number-of-maximum-bitwise-or-subsets/)

## 思路

整个数组按位或的结果就是子集能取得的最大 OR（再多元素也只会增加或保持不变）。然后用二进制掩码枚举所有非空子集，逐个求 OR，统计等于最大值的子集个数。

## 复杂度

- 时间：O(n × 2ⁿ)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
