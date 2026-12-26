# 32-Bit RISC-V (RV32I) Tek Çevrimli İşlemci

BIL 303 dönem sonu projesi.

**EDA Playground bağlantısı:**[ BURAYA_SHARE_LINK_YAPISTIR](https://edaplayground.com/x/Uy5w)

## Dosyalar

- `design.sv`: işlemcinin alt modülleri ve üst modül (`riscv_single_cycle`)
- `testbench.sv`: saat, reset ve otomatik sonuç kontrolü
- `program.mem`: 9 komutluk doğrulama programı

## Desteklenen komutlar

add, sub, and, or, addi, lw, sw, beq

## Beklenen sonuçlar

x1 = 10, x2 = 6, x3 = 16, x4 = 4, x5 = 16, x6 = 0, x7 = 20, RAM[4] = 16
