# 2171. Removing Minimum Number of Magic Beans

[LeetCode](https://leetcode.com/problems/removing-minimum-number-of-magic-beans/)

## 思路

将豆子数组升序排序。枚举最终保留下来的值 `x = beans[i]`，那么所有小于 `x` 的豆子必须全部移除，大于 `x` 的豆子需要减少到 `x`。最终剩下的豆子总数为 `(n - i) * x`，而所有豆子的总和为 `total`，因此代价为：

`total - (n - i) * x`

对所有 `i` 取最小值即可。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)（原地排序）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
