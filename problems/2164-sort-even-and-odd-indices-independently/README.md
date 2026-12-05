# 2164. Sort Even and Odd Indices Independently

[LeetCode](https://leetcode.com/problems/sort-even-and-odd-indices-independently/)

## 思路

把数组复制到静态缓冲区，然后用选择排序分别处理两组下标：偶数下标的元素按升序排列，奇数下标的元素按降序排列。排序只在同组内交换，元素始终留在原下标位置。

## 复杂度

- 时间：O(n²)
- 空间：O(n)（静态结果缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
