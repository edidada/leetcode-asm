# 981. Time Based Key-Value Store

[LeetCode](https://leetcode.com/problems/time-based-key-value-store/)

## 思路

用一个数组存全部写入记录，每条记录保存 key 指针、value 指针和时间戳。`set` 直接追加；`get` 线性扫描所有同名 key，取时间戳不超过查询值中最大的那一条。数据规模小，线性扫描足够。

## 复杂度

- 时间：`set` O(1)，`get` O(写入次数)
- 空间：O(写入次数)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。