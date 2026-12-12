# 57. Insert Interval

[LeetCode](https://leetcode.com/problems/insert-interval/)

## 思路

三段式：先原样输出右端点小于新区间左端点的区间；再不断吸收与新区间重叠的区间，把新区间扩成并集；最后原样输出剩下的区间。

## 复杂度

- 时间 O(n)，空间 O(n)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
