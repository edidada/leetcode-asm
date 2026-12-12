# 16. 3Sum Closest

[LeetCode](https://leetcode.com/problems/3sum-closest/)

## 思路

先把 `nums` 拷进 `.bss` 缓冲（不修改调用方数组）并做插入排序——题目规模 `n <= 500`，O(n²) 的排序完全够用，还省掉 `qsort` 与比较函数的间接调用。

排序后固定 `i`，用 `l = i+1`、`r = n-1` 双指针夹逼：三数之和小于 `target` 就右移 `l`，大于就左移 `r`，等于直接返回；全程维护与 `target` 差值绝对值最小的和。

## 复杂度

- 时间：O(n²)
- 空间：O(n)（排序副本）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（含 400 组随机用例与 O(n³) 暴力对拍）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
