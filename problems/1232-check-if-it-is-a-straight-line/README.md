# 1232. Check If It Is a Straight Line

[LeetCode](https://leetcode.com/problems/check-if-it-is-a-straight-line/)

## 思路

用前两个点得到方向向量 `(dx, dy)`，对后续每个点计算叉积：`(x - x0) * dy` 与 `(y - y0) * dx`。若所有点都满足两者相等，则所有点共线。使用 64 位有符号乘法避免溢出。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
