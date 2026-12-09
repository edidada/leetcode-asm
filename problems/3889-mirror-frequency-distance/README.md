# 3889. Mirror Frequency Distance

[LeetCode](https://leetcode.com/problems/mirror-frequency-distance/)

## 思路

用 36 个计数器统计 `a-z` 与 `0-9`，再遍历 13 组字母镜像对和 5 组数字镜像对，累加 `|freq(c) - freq(m)|`；每对只算一次。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
