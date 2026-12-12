# 71. Simplify Path

[LeetCode](https://leetcode.com/problems/simplify-path/)

## 思路

按斜杠切段，忽略空段和单点段；双点段弹出栈顶（栈空则忽略）；栈里记录每段结束后的长度，弹出时直接回退长度，最后一次性拼出结果。

## 复杂度

- 时间 O(n)，空间 O(n)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
