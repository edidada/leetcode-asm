# 3531. Count Covered Buildings

[LeetCode](https://leetcode.com/problems/count-covered-buildings/)

## 思路

建筑 `(r, c)` 被覆盖需要同时满足：

- 同一行中存在列号小于 `c` 的建筑，也存在列号大于 `c` 的建筑；
- 同一列中存在行号小于 `r` 的建筑，也存在行号大于 `r` 的建筑。

预处理每一行的最小/最大列，以及每一列的最小/最大行，即可 O(1) 判断每个建筑。

## 复杂度

- 时间：O(n + buildingsSize)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
