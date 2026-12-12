# 1054. Distant Barcodes（GAS 版）

[LeetCode](https://leetcode.com/problems/distant-barcodes/)

## 思路

1. 统计每个条码出现次数。
2. 按出现次数降序排列（这里用插入排序处理去重后的值列表）。
3. 先往偶数下标 `0, 2, 4, ...` 依次放，放满后回到下标 1 继续放奇数位。

出现最多的条码会占据相隔 2 的位置，因此相邻位置一定不会是同一个值；题目保证有解，这个构造总是成功。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V + k²)（`V` 是值域，`k` 是不同值个数）
- 空间：O(V)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。