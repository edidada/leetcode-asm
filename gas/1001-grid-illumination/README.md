# 1001. Grid Illumination（GAS 版）

[LeetCode](https://leetcode.com/problems/grid-illumination/)

## 思路

坐标范围到 1e9，必须用哈希表而不是二维数组。维护五张开放寻址哈希表：每行的灯数、每列的灯数、主对角线（`r-c`）、副对角线（`r+c`）的灯数，以及灯的位置集合（用 `r << 32 | c` 作 key）。

对每个查询：四个方向任一计数大于 0 则该格被照亮；然后遍历以查询点为中心的 3×3，若某格有灯就从五张表里各减一（灯位置表减到 0 后视为已关灯，靠 `hm_get` 返回 0 判断）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((lamps + queries) · 9)，均摊接近 O(1)
- 空间：O(lamps)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。