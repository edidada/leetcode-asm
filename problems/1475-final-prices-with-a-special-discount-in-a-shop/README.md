# 1475. Final Prices With a Special Discount in a Shop

[LeetCode](https://leetcode.com/problems/final-prices-with-a-special-discount-in-a-shop/)

## 思路

对每个位置 `i`，向右寻找第一个满足 `prices[j] <= prices[i]` 的 `j`。若找到，最终价格为 `prices[i] - prices[j]`；否则保持原价。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)（返回结果）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
