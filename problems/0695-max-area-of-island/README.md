# 695. Max Area of Island

[LeetCode](https://leetcode.com/problems/max-area-of-island/)

## 思路

把二维格子按扁平下标 `r * 列数 + c` 遍历。遇到值为 1 的格子，把它压栈并置 0 作为访问标记，然后循环弹栈：弹出一个下标，用一次 `div` 拆出 `r`、`c`，计数加一，再把上下左右四个方向中值为 1 的格子置 0 并压栈。每个连通块的计数取最大值即为答案。

格子是 `int`，取元素一律按 4 字节粒度（`[base + idx*4]`），不能按字节比较，否则列号大于 0 时会读到同一个 int 的高位字节。

栈用 `.bss` 里的静态数组，避免动态分配；每个格子最多入栈一次，数组大小按 `50 x 50` 上限留足余量。

## 复杂度

- 时间：O(m * n)
- 空间：O(m * n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。