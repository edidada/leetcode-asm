# 93. Restore IP Addresses

[LeetCode](https://leetcode.com/problems/restore-ip-addresses/)

## 思路

回溯切 4 段。状态是「当前位置 pos + 已切段数 part」，每段枚举 1~3 位数字：大于 255 剪枝、长度超过 3 位剪枝、多位时前导 0 剪枝，并按剩余位数做可行性剪枝（剩余位数必须在 `4-part` 到 `3*(4-part)` 之间）。凑满 4 段且正好走到字符串末尾时，把拼好的地址拷进静态缓冲。

## 复杂度

- 时间 O(n·2^n) 级别或按题目规模（见实现），空间 O(输出规模)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
