# 15. 3Sum

[LeetCode](https://leetcode.com/problems/3sum/)

## 思路

先把 nums 拷贝到 .bss 并插入排序（不改调用方数组），再固定 i、用 l/r 双指针夹逼；i、l、r 三处都跳过重复值。三个和用 32 位比较（元素最大 1e5，不会溢出）。三元组写进静态缓冲 ts_buf，out[i] 直接指向缓冲内 3 个 int。

## 复杂度

- 时间 O(n²)，空间 O(1)（另有静态输出缓冲）

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
