# 1796. Second Largest Digit in a String

[LeetCode](https://leetcode.com/problems/second-largest-digit-in-a-string/)

## 思路

扫描字符串，只处理 `'0'` 到 `'9'` 的字符。维护最大数字 `max1` 和第二大数字
`max2`（初始均为 `-1`）：遇到更大的数字时依次下移，遇到介于两者之间且不重复的
数字时更新 `max2`。最终 `max2` 即为答案，不存在时是 `-1`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
