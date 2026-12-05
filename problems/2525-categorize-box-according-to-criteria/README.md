# 2525. Categorize Box According to Criteria

[LeetCode](https://leetcode.com/problems/categorize-box-according-to-criteria/)

## 思路

先判断是否 Bulky：任意一维不小于 `10^4`，或体积不小于 `10^9`。当所有维度都小于 `10^4` 时体积不超过 `10^12`，因此用 64 位乘法安全。再判断 `mass >= 100` 是否 Heavy，最后组合两个标志返回对应字符串。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
