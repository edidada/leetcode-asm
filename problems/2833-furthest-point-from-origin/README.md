# 2833. Furthest Point From Origin

[LeetCode](https://leetcode.com/problems/furthest-point-from-origin/)

## 思路

`L` 让位置减一，`R` 让位置加一，`_` 可以自由选择方向。先算出 `L - R` 的净值，再把所有下划线都朝净值的方向走，最远距离即 `|L - R| + 下划线数量`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
