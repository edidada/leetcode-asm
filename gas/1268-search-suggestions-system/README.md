# 1268. Search Suggestions System（GAS 版）

[LeetCode](https://leetcode.com/problems/search-suggestions-system/)

## 思路

先把 `products` 排序。对 `searchWord` 的每个前缀，在有序数组里二分出第一个不小于该前缀的位置 `lo`，然后从 `lo` 开始向后收集，最多取 3 个以该前缀开头的单词。前缀匹配用逐字符比较实现。

返回二维数组，`returnColumnSizes[i]` 记录第 `i` 个前缀命中的单词个数（0 到 3）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m * log n + m * k)，`m` 为查询长度，`n` 为产品数量，`k` 为单次匹配的扫描量
- 空间：O(1) 额外（不计返回结果）
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
