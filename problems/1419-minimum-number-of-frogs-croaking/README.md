# 1419. Minimum Number of Frogs Croaking

[LeetCode](https://leetcode.com/problems/minimum-number-of-frogs-croaking/)

## 思路

把一次 `croak` 看成 5 级流水线 `c → r → o → a → k`。

逐字符推进：

- `c` 表示一只新青蛙开始叫，进行中数量加一并更新峰值；
- `r/o/a` 必须在上一个阶段有青蛙等着，否则字符串非法；
- `k` 表示一只青蛙叫完，进行中数量减一；
- 任何顺序不对（例如 `r` 前面没有 `c`）直接返回 `-1`。

扫描结束后还留有未完成的叫声也返回 `-1`，否则答案为进行中数量的峰值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
