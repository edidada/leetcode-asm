# 65. Valid Number

[LeetCode](https://leetcode.com/problems/valid-number/)

## 思路

先去首尾空格，再跑 9 状态的状态机：0 起始、1 符号、2 整数、3 整数后小数点、4 无整数部分的小数点、5 小数、6 e/E、7 指数符号、8 指数数字；只有 2/3/5/8 是接受态。

## 复杂度

- 时间 O(n)，空间 O(1)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
