# 1093. Statistics from a Large Sample

[LeetCode](https://leetcode.com/problems/statistics-from-a-large-sample/)

## 思路

`count[i]` 表示数值 `i` 出现了几次，值域固定为 `0..255`，所以一趟遍历就能拿到：

- `min`：第一个 `count[i] > 0` 的下标；
- `max`：最后一个 `count[i] > 0` 的下标；
- `mode`：`count[i]` 最大的下标；
- `mean = Σ i·count[i] / Σ count[i]`，用 64 位整数累加避免溢出。

中位数按「第 k 个样本落在哪个桶」求：总数为奇数取中间那个；偶数取第 `n/2-1` 和 `n/2` 个的平均。

## 复杂度

- 时间：O(256)
- 空间：O(256)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。