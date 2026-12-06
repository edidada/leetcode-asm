# 2086. Minimum Number of Food Buckets to Feed the Hamsters

[LeetCode](https://leetcode.com/problems/minimum-number-of-food-buckets-to-feed-the-hamsters/)

## 思路

贪心扫描。遇到没被左边桶喂到的 `H` 时，优先在 `i+1` 放桶，这样一个桶可以同时喂 `i`、`i+1`、`i+2`；如果右边不可用，再尝试在 `i-1` 放桶。都无法放置说明无解。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
