# RISC-V (RV32IM) 處理器核心
### RISC-V (RV32IM) Core in SystemVerilog

## 專案簡介 

這是一個基於 SystemVerilog 設計並且實現 32 位元 RISC-V 處理器核心。專案目的為深入學習計算機結構與系統的基礎原理，從指令週期、管線化設計，到處理各種指令集與危障問題。

處理器採用**三級管線 (Three-Stage Pipeline)** 架構，並在 Intel DE0-CV FPGA 開發板上進行了驗證。此專案為國立臺灣海洋大學「計算機系統設計」課程的成果。

---

## 主要功能與特色 

*   **指令集架構 (ISA):** RISC-V RV32IM (部分指令)
*   **管線階段 (Pipeline Stages):** 3-Stage:
    1.  **取指 (Instruction Fetch, IF)**
    2.  **解碼 (Instruction Decode, ID)**
    3.  **執行 (Execute, EX)**
*   **記憶體架構:** 哈佛架構 (Harvard Architecture)，將指令與資料記憶體分離。

### 已實作指令集 

核心支援了 RV32IM 指令集的常用指令，包含算術邏輯、記憶體存取、條件分支與跳躍等功能。

| 指令類型 | 已實作指令                                                                                                                                                              |
| :-------------- | :---------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **立即數定址**      | `ADDI`, `SLTI`, `SLTIU`, `ANDI`, `ORI`, `XORI`, `SLLI`, `SRLI`, `SRAI`       |
| **暫存器定址**      | `ADD`, `SUB`, `AND`, `OR`, `XOR`, `SLT`, `SLTU`, `SLL`, `SRL`, `SRA`         |
| **條件分支指令**    | `BEQ`, `BNE`, `BLT`, `BGE`, `BLTU`, `BGEU`                                    |
| **無條件跳躍指令**  | `JAL`, `JALR`, `LUI`, `AUIPC`                                                 |
| **記憶體存取**      | `SW`, `SH`, `SB`,`LW`, `LH`, `LB`, `LHU`, `LBU`                              |
| **乘除法指令**      | `MUL`, `MULH`, `MULHSU`, `MULHU`, `DIV`, `DIVU`, `REM`, `REMU`               |

### 危障處理 

*   **控制危障 :**
    *   在 ID 階段進行分支判斷，若分支成立，則**刷新 (Flush)** IF/ID 管線中的指令，並將 PC 更新為分支目標位址。能有效解決由分支和跳躍指令引起的控制危障。

*   **資料危障 :**
    *   透過**前饋單元 (Forwarding Unit)** 解決 **EX-EX** 資料相依問題，將前一指令在 EX 階段的運算結果直接前饋給下一指令使用，避免了不必要的管線停頓 (Stall)。
    *   對於 **Load-Use Hazard** (`LW` 指令後緊跟著使用該暫存器的指令)，設計採用**管線停頓 (Stall)** 一個週期的方法來解決。

---

## 硬體架構圖

處理器核心的整體架構如下圖所示，展示了三級管線、控制單元、前饋單元以及各主要模組之間的互動。紫色框為危障處理-前饋單元

![architecture](doc/architecture.png)

---

## 模組說明

專案的核心設計位於 `rtl/` 目錄下，各模組功能如下：

*   `RISCV_Core.sv`: 處理器頂層模組，整合所有子模組。內含Controller控制單元，核心的有限狀態機 (FSM)，根據指令 opcode 與 funct3/7 產生各階段所需的控制信號。
*   `Inst_Dec.sv`: 指令解碼器，將 32 位元指令拆解成各個欄位，並處理立即數的擴展。
*   `Reg_file.sv`: 32x32 位元的暫存器檔案，支援同步寫入與非同步讀取。
*   `ALU.sv`: 算術邏輯單元，負責執行所有算術與邏輯運算。
*   `MUL.sv`: 32位元乘法器，負責處理 `MUL`, `MULH`, `MULHU`, `MULHSU` 等 RV32M 指令。
*   `DIV.sv`: 32位元除法/餘數器，負責處理 `DIV`, `DIVU`, `REM`, `REMU` 等 RV32M 指令。
*   `LSU.sv`: 載入/儲存單元，負責與資料記憶體 (RAM) 進行互動，處理不同寬度 (Byte, Half-word, Word) 的資料存取。

---

## 模擬與驗證 

專案使用 **ModelSim** 進行功能性模擬與驗證。測試檔案位於 `tb/` 目錄下。

### 模擬結果展示

下圖展示了的程式在模擬器中的執行波形，驗證了模組的正確性。

![LED](doc/simulation_waveform/LED.png)

---

![64位元乘法](doc/simulation_waveform/64位元乘法.png)
---

## FPGA 實現

處理器核心已成功在 **Intel DE0-CV (Cyclone V)** 開發板上實現。FPGA 相關的頂層設計與設定檔位於 `fpga/` 目錄下。

*   **板端功能:**
    *   執行儲存在 `Program_Rom` 中的程式。
    *   透過板上的七段顯示器即時顯示某個特定暫存器 (如 `x31`) 的值，以視覺化程式執行結果。
    *   使用 `clock_divider` 將 50MHz 的板載時脈降頻，以便人眼觀察七段顯示器的變化。

---

## 開發工具

*   **設計語言:** SystemVerilog
*   **模擬工具:** ModelSim
*   **合成與實現工具:** Intel Quartus Prime
*   **FPGA 開發板:** Terasic DE0-CV
