# 2678. Number of Senior Citizens

[LeetCode](https://leetcode.com/problems/number-of-senior-citizens/)

## 思路

每个乘客信息长度为 18，其中下标 11 和 12 是年龄的两位数字字符。把这两个字符转成数字组合成年龄，统计严格大于 60 的人数。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
