# 93. Restore IP Addresses

[LeetCode](https://leetcode.com/problems/restore-ip-addresses/)

## 思路

三重循环枚举前三段长度 `a`、`b`、`c`（各 1~3 位），第四段长度由总长推出：`n - a - b - c` 必须落在 1~3。这样最多 27 种切分，逐段校验「多位数不能有前导零」和「数值 ≤ 255」，全部通过才把 `a.b.c.d` 写进静态结果区（每条独立 24 字节缓冲，显式补 `\0`）。

## 复杂度

- 时间 O(n·2^n) 级别或按题目规模（见实现），空间 O(输出规模)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
