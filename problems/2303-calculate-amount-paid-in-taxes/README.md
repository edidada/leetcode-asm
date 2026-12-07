# 2303. Calculate Amount Paid in Taxes

[LeetCode](https://leetcode.com/problems/calculate-amount-paid-in-taxes/)

## 思路

税档按上界递增给出。依次计算每个税档中实际落入的金额，乘以该档税率并累加。
为了避免浮点累计误差，先用整数计算总税额的 100 倍，最后除以 `100.0` 得到
`double` 结果。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
