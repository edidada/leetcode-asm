# 1131. Maximum of Absolute Value Expression

[LeetCode](https://leetcode.com/problems/maximum-of-absolute-value-expression/)

## 思路

`|a[i]-a[j]| + |b[i]-b[j]| + |i-j|` 去掉每个绝对值符号后只有 4 种组合：

`(±a[i] ± b[i] + i) - (±a[j] ± b[j] + j)`

对每种组合，扫一遍同时维护最大值与最小值，两者之差就是这种组合下的候选答案，四种取最大。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。