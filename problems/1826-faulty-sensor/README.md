# 1826. Faulty Sensor

[LeetCode](https://leetcode.com/problems/faulty-sensor/)

## 思路

先找到两个数组第一个不同的位置 `i`。从 `i` 开始逐位检查两条错位一个元素的子序列：

- `sensor1[i+1] == sensor2[i]` 一直成立，则 `sensor1` 丢了数据，返回 1。
- 否则若 `sensor1[i] == sensor2[i+1]` 一直成立，则 `sensor2` 丢了数据，返回 2。
- 其它情况无法判断（或没有缺陷），返回 -1。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
