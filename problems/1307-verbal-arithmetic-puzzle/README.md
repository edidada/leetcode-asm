# 1307. Verbal Arithmetic Puzzle

[LeetCode](https://leetcode.com/problems/verbal-arithmetic-puzzle/)

## 思路

把竖式加法转成线性方程：每个字母有一个权重，出现在加数中按位权加、出现在结果中按位权减，于是要求

`Σ coeff[c] * digit[c] == 0`

且所有字母的数字互不相同。

- 位数大于 1 的单词（含结果）首位字母不能为 0，用 `lead` 标记；
- 系数为 0 的字母（在等号两边出现次数相同）可以忽略；
- 按 `|coeff|` 降序排序字母，DFS 逐位试数字；
- 剪枝：当前累加值 `acc` 的绝对值不能超过「剩余字母的 `|coeff|` 之和 × 9」，否则必然归不到 0。

## 复杂度

- 时间：最坏 O(10!)，剪枝后远小于此
- 空间：O(字母数)
## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
