# 1243. Array Transformation

[LeetCode](https://leetcode.com/problems/array-transformation/)

## 思路

按天模拟。每天使用一个新缓冲区同时计算所有位置：

- 比左右邻居都小的元素加一；
- 比左右邻居都大的元素减一；
- 其余元素保持不变。

两端元素永远不变。若某一天没有任何元素变化，数组达到稳定状态，返回当前缓冲区。

## 复杂度

- 时间：O(d · n)，d 为稳定所需天数
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
