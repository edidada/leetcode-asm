# 1356. Sort Integers by The Number of 1 Bits

[LeetCode](https://leetcode.com/problems/sort-integers-by-the-number-of-1-bits/)

## 思路

复制原数组到静态缓冲区，同时用逐位右移的方法统计每个整数的二进制中 1 的个数。
然后按比较键 `(1 的个数, 数值)` 做升序选择排序：
先比较 1 的个数，个数相同再比较数值本身。

## 复杂度

- 时间：O(n² + n log V)，其中 V 为元素最大值
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
