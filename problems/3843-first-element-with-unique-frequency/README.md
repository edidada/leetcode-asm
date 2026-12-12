# 3843. First Element with Unique Frequency

[LeetCode](https://leetcode.com/problems/first-element-with-unique-frequency/)

## 思路

堆排序后按值分块统计 `(值, 频次)`，再用一个「频次→出现次数」数组统计每个频次被多少种值用到；最后按原数组顺序对每个值二分定位其频次，频次计数为 1 即答案。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
