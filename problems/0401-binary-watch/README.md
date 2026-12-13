# 401. Binary Watch

[LeetCode](https://leetcode.com/problems/binary-watch/)

## 思路

小时取值 0–11、分钟取值 0–59，直接枚举所有组合，用二进制 1 的个数之和匹配 `turnedOn`，命中就格式化成 `h:mm` 写入静态缓冲。

## 复杂度

- 时间：O(12 × 60)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。