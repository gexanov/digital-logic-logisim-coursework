FINAL BEST-EFFORT PACK

Что открывать сначала
1) proto_pack/CdM8_MMIO_Display_16x16_Proto.circ
2) proto_pack/CdM-8-mark5-banks.circ
3) CocoIDE-V1.91/cocoideV1.91.pyw
4) life_display_demo.asm

Что здесь уже есть
- рабочая toolchain-база CocoIDE
- reference CPU-схема
- отдельный 16x16 display proto-pack
- asm starter и compiled .obj (если сборка прошла)

Что здесь НЕ обещано как полностью проверенное
- что конкретная Logisim-проводка MMIO-устройства уже на 100% прогнана интерактивно
- в этой среде нет возможности честно прогнать сам Logisim-схемотехнический runtime

Поэтому это лучший честный комплект:
- всё, что нужно, собрано в одном месте
- адресный протокол и asm согласованы
- дальше открывается и доводится уже в Logisim/CocoIDE

Выбранный MMIO-протокол
0xF0 row index
0xF1 row low
0xF2 row high
0xF3 commit/control
