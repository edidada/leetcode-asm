# 3114. Latest Time You Can Obtain After Replacing Characters

[LeetCode](https://leetcode.com/problems/latest-time-you-can-obtain-after-replacing-characters/)

## 思路

贪心替换。小时十位为 `?` 时，若小时个位不超过 `3` 或也是 `?` 则填 `2`，否则填 `1`；小时个位为 `?` 时，若十位是 `2` 填 `3`，否则填 `9`。分钟十位最大为 `5`，分钟个位最大为 `9`。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
