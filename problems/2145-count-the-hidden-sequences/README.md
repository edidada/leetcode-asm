# 2145. Count the Hidden Sequences

[LeetCode](https://leetcode.com/problems/count-the-hidden-sequences/)

## 思路

设隐藏数组的第一个元素为 `x`，根据差分数组可以求出所有前缀和，记最小值为 `minP`、最大值为 `maxP`。隐藏数组的每个元素都等于 `x + 前缀和`，因此需要满足：

- `x + minP >= lower`
- `x + maxP <= upper`

满足条件的 `x` 个数为 `(upper - lower) - (maxP - minP) + 1`，若小于等于 0 则答案为 0。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
