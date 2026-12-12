# 1504. Count Submatrices With All Ones（GAS 版）

[LeetCode](https://leetcode.com/problems/count-submatrices-with-all-ones/)

## 思路

逐行处理，维护 `height[c]`：以当前行为底、第 `c` 列向上连续 1 的个数。

对每一行，枚举左端点 `c1`，向右扩展 `c2` 并维护区间最小高度 `hmin`。以 `[c1, c2]` 为列的矩形，其高度可取 `1..hmin`，共贡献 `hmin` 个；`hmin` 归零即中断。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(rows × cols²)
- 空间：O(cols)

参数说明：列数为 `matColSize[0]`。

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
