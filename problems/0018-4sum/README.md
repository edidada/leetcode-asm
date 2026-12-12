# 18. 4Sum

[LeetCode](https://leetcode.com/problems/4sum/)

## 思路

拷贝后插入排序，双重循环固定 i/j，再用 k/l 双指针夹逼，四处都跳过重复值；四数之和用 64 位累加，避免 1e9 量级的溢出。结果写进静态缓冲 fs_buf，out[idx] 指向缓冲内 4 个 int。

## 复杂度

- 时间 O(n³)，空间 O(1)（另有静态输出缓冲）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
