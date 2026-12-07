# 2517. Maximum Tastiness of Candy Basket

[LeetCode](https://leetcode.com/problems/maximum-tastiness-of-candy-basket/)

## 思路

二分答案 `mid`，判断能否选出 `k` 个价格，使任意两两差值都不小于 `mid`。
排序后贪心检查：先选最小的价格，之后每当当前价格与上一个被选价格之差
不小于 `mid` 就选中它；能选够 `k` 个则 `mid` 可行。

答案具有单调性，因此可以二分。

## 复杂度

- 时间：O(n log n + n log V)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
