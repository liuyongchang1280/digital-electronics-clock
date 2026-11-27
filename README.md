# 数字电子技术课程设计 · 数字钟（DTxs2）

Quartus II 工程 `VHDL.qpf`：用 VHDL 写时/分/秒计数器，在 Block Editor 里搭顶层 `sx2.bdf`，配合动态扫描驱动数码管显示时间。

器件：**EP4CE10E22C8**（Cyclone IV E），引脚约束见 `VHDL.qsf`。

## 计时模块

| 文件 | 功能 | 说明 |
|---|---|---|
| `count_100.vhd` | 百分秒计数器 | 00–99，满 99 进位 |
| `count_sec.vhd` | 秒计数器 | 00–59，满 59 进位 |
| `count_hour.vhd` | 时计数器 | 00–23，到 23 后回零（24 小时制） |

三个计数器端口一致：`clk, rst, en` 输入，`q0/q1`（或 `q6/q7`）输出两位十进制数（各 4 bit），`cout` 为进位。

## 显示与外围模块

| 文件 | 功能 |
|---|---|
| `decode4_7.vhd` | 4 位 BCD → 七段译码 |
| `decode_3to8.vhd` | 3-8 译码器（位选） |
| `mux8.vhd` / `mux8_1.vhd` / `mux3_1.vhd` | 8 选 1、3 选 1 数据选择（显示数据切换） |
| `D818YMQ.vhd` | 8 选 1（8 位）选择器 |
| `m8.vhd` | 取模计数器 |
| `modulo_2_counter.vhd` / `modulo_8_counter.vhd` | 模 2 / 模 8 计数器 |
| `dongtai.bdf` | 数码管动态扫描 |
| `4-4register.bdf` / `register.bdf` / `cun0.bdf` | 4 位寄存器 / 数据锁存 |
| `c373.bdf` / `DCF.bdf` / `mux8.bdf` / `shiyan.bdf` / `sx.bdf` | 子模块与实验用原理图 |

## 顶层 `sx2.bdf`

| 端口 | 说明 |
|---|---|
| `clk` / `clk1` | 时钟输入 |
| `rst` | 复位 |
| `en` / `enn` | 使能 |
| `mode[1:0]` | 显示/计数模式选择 |
| `time[7:0]` | 时间数据 |
| `an1` | 数码管位选 |
| `y[7:0]` | 七段段码输出 |

波形激励见 `Waveform.vwf` ~ `Waveform5.vwf`、`count_100.vwf`、`D818YMQ.vwf` 等。

## 编译

1. Quartus II / Quartus Prime 打开 `VHDL.qpf`（顶层实体 `sx2`）
2. `Processing > Start Compilation`
3. 下载生成的 `.sof`

2025-06-22 编译通过：Fitter Successful，341 个逻辑单元（3%），24/92 引脚。

> 仓库只保留源码、工程设置与波形文件；编译产物、`.bak`、实验报告（`.doc/.docx`）均不入库。
