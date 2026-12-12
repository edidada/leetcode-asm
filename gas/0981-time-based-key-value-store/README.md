# 981. Time Based Key-Value Store（GAS 版）

[LeetCode](https://leetcode.com/problems/time-based-key-value-store/)

## 思路

用一个数组存全部写入记录，每条记录保存 key 指针、value 指针和时间戳。`set` 直接追加；`get` 线性扫描所有同名 key，取时间戳不超过查询值中最大的那一条。数据规模小，线性扫描足够。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：`set` O(1)，`get` O(写入次数)
- 空间：O(写入次数)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。