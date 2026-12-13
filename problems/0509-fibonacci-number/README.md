# 509. Fibonacci Number

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：两个变量滚动迭代，`n < 2` 直接返回 `n`。
- 复杂度：时间 O(n)，空间 O(1)。

## 测试

- F(0..4) = 0,1,1,2,3；F(10)=55；F(20)=6765；F(30)=832040。