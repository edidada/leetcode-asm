# 2145. Count the Hidden Sequences（GAS 版）

[LeetCode](https://leetcode.com/problems/count-the-hidden-sequences/)

## 思路

设隐藏数组的第一个元素为 `x`，根据差分数组可以求出所有前缀和，记最小值为 `minP`、最大值为 `maxP`。隐藏数组的每个元素都等于 `x + 前缀和`，因此需要满足：

- `x + minP >= lower`
- `x + maxP <= upper`

满足条件的 `x` 个数为 `(upper - lower) - (maxP - minP) + 1`，若小于等于 0 则答案为 0。

## GAS 要点

- 比较结果用 cmov 做无分支选择。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

