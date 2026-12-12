# 16. 3Sum Closest（GAS 版）

[LeetCode](https://leetcode.com/problems/3sum-closest/)

## 思路

把 `nums` 拷进 `.bss` 缓冲并插入排序（不改调用方数组），再固定 `i`、双指针 `l = i+1`、`r = n-1` 夹逼，按三数之和与 `target` 的大小关系移动指针，维护差值绝对值最小的和。

## GAS 要点

- 绝对值用无分支写法：`sarl $31, %ecx` 得到符号掩码，`xorl` 后 `subl` 即得 `|x|`。
- 缓冲用 `.align 4` + `.space 2000`（`n <= 500` 个 int）。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

## 文件

- `solution.s`：GAS AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（含随机暴力对拍，与 NASM 版共用）
