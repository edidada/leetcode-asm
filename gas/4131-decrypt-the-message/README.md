# 4131. Decrypt the Message（GAS 版）

[LeetCode](https://leetcode.com/problems/decrypt-the-message/)

## 思路

以空格切分标记，每个标记是「字母段 + # + 密钥」。密钥取 mod 26 后让字母向前（反向）移动，然后丢掉 # 与密钥。输出一定不比输入长，所以用读写双指针原地重写。

## GAS 要点

- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 `.section .note.GNU-stack,",@progbits` 标记栈不可执行。
- 字符常量写成数值（`$32` 空格、`$35` 井号、`$97` 字母 a），与仓库里其他 GAS 解法保持一致；密钥逐位累加时用 `divl` 取 mod 26，避免 32 位溢出。

## 复杂度

- 时间：O(|s|)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
