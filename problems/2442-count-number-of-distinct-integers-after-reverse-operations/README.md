# 2442. Count Number of Distinct Integers After Reverse Operations

[LeetCode](https://leetcode.com/problems/count-number-of-distinct-integers-after-reverse-operations/)

## 思路

用一个布尔集合记录原数组中的每个数，以及每个数反转十进制位后得到的数。最后统计集合中不同值的个数。由于数值不超过 10^6，集合大小固定为 1000001。

## 复杂度

- 时间：O(n × d + 10^6)，d 为位数
- 空间：O(10^6)（静态布尔集合）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
