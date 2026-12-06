# 2021. Brightest Position on Street

[LeetCode](https://leetcode.com/problems/brightest-position-on-street/)

## 思路

每盏灯照亮区间 `[position - range, position + range]`。把区间转成差分事件：左端点 `+1`，右端点后一位 `-1`。按坐标排序后扫描，累加得到每个位置（事件点）的亮度，记录最大值及其最左坐标。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
