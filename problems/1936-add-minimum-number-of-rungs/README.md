# 1936. Add Minimum Number of Rungs

[LeetCode](https://leetcode.com/problems/add-minimum-number-of-rungs/)

## 思路

从 0 出发依次考虑每个横档，记与前一个落脚点的距离为 `gap`：

- 若 `gap <= dist`，可以直接到达；
- 否则需要在中间补充横档，数量为 `ceil(gap / dist) - 1`，即 `(gap - 1) / dist`。

累加所有需要补充的数量。使用 64 位寄存器保存距离，避免相减时溢出。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
