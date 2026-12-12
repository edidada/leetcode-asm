# 1344. Angle Between Hands of a Clock（GAS 版）

[LeetCode](https://leetcode.com/problems/angle-between-hands-of-a-clock/)

## 思路

把角度都用"半度"整数表示：时针为 60*hour+minutes，分针为 12*minutes；12 点按 0 点处理。差值取绝对值后与 360°-差值比较取小，最后除 2 得到浮点角度，完全避开浮点累积误差。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
