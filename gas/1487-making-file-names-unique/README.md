# 1487. Making File Names Unique（GAS 版）

[LeetCode](https://leetcode.com/problems/making-file-names-unique/)

## 思路

维护一张"已占用名字"的哈希表，值是该名字下一次应尝试的后缀 `k`。

对每个名字 `s`：

- 未被占用：直接使用，插入哈希表，`k = 1`；
- 已被占用：从 `k` 开始拼接 `s(k)`，若仍被占用就 `k+1`；找到空位后插入 `s(k)`，并把 `s` 的 `k` 更新为 `k+1`。

哈希表用开放寻址（线性探测），字符串存指针，哈希函数为 `h = h * 33 + c`。新生成的字符串放进静态 arena，保证指针长期有效。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：期望 O(总字符数)
- 空间：O(名字数量 + 总长度)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
