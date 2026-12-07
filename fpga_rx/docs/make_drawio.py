"""Generate rx_chain_block_diagram.drawio (draw.io / diagrams.net)."""
from xml.sax.saxutils import quoteattr
import zlib, base64, urllib.parse, sys

cells = []
_id = [10]
def nid():
    _id[0] += 1
    return f"c{_id[0]}"

def box(label, x, y, w, h, style, parent="1", cid=None):
    cid = cid or nid()
    cells.append(f'<mxCell id="{cid}" value={quoteattr(label)} style="{style}" vertex="1" parent="{parent}">'
                 f'<mxGeometry x="{x}" y="{y}" width="{w}" height="{h}" as="geometry"/></mxCell>')
    return cid

def edge(src, dst, style, label="", pts=(), exit=None, entry=None):
    cid = nid()
    st = style
    if exit:  st += f"exitX={exit[0]};exitY={exit[1]};exitDx=0;exitDy=0;"
    if entry: st += f"entryX={entry[0]};entryY={entry[1]};entryDx=0;entryDy=0;"
    pts_xml = ""
    if pts:
        pts_xml = '<Array as="points">' + "".join(f'<mxPoint x="{x}" y="{y}"/>' for x, y in pts) + "</Array>"
    cells.append(f'<mxCell id="{cid}" value={quoteattr(label)} style="{st}" edge="1" parent="1" source="{src}" target="{dst}">'
                 f'<mxGeometry relative="1" as="geometry">{pts_xml}</mxGeometry></mxCell>')
    return cid

# ---------------- styles
CONT = "rounded=1;arcSize=2;whiteSpace=wrap;html=1;verticalAlign=top;align=left;spacingLeft=10;spacingTop=4;fontStyle=1;fontSize=15;"
RTL  = "rounded=1;arcSize=6;whiteSpace=wrap;html=1;fillColor=#fff2cc;strokeColor=#d6b656;fontSize=12;align=center;verticalAlign=middle;strokeWidth=2;"
XIP  = "rounded=1;arcSize=6;whiteSpace=wrap;html=1;fillColor=#e1d5e7;strokeColor=#9673a6;fontSize=12;align=center;verticalAlign=middle;strokeWidth=2;"
INF  = "rounded=1;arcSize=6;whiteSpace=wrap;html=1;fillColor=#f5f5f5;strokeColor=#666666;fontSize=12;align=center;verticalAlign=middle;"
MEM  = "rounded=0;whiteSpace=wrap;html=1;fillColor=#ffffff;strokeColor=#6c8ebf;fontSize=11;align=center;verticalAlign=middle;"
NOTE = "rounded=1;arcSize=4;whiteSpace=wrap;html=1;fillColor=#ffffff;strokeColor=#999999;dashed=1;fontSize=11;align=left;verticalAlign=top;spacingLeft=6;spacingTop=4;"
TXT  = "text;html=1;align=left;verticalAlign=top;whiteSpace=wrap;fontSize=11;"
E    = "edgeStyle=orthogonalEdgeStyle;rounded=0;html=1;endArrow=block;endFill=1;fontSize=11;labelBackgroundColor=#ffffff;"
STREAM = E + "strokeColor=#1f5fbf;strokeWidth=3;"
AXIMM  = E + "strokeColor=#7b3fa0;strokeWidth=2;startArrow=block;startFill=1;"
LITE   = E + "strokeColor=#d79b00;strokeWidth=2;dashed=1;"
CFG    = E + "strokeColor=#8c8c8c;strokeWidth=2;dashed=1;dashPattern=3 3;endArrow=open;"
JTAG   = E + "strokeColor=#b85450;strokeWidth=2;dashed=1;startArrow=block;startFill=1;"

# ---------------- title
box("<b>Sensing receiver chain on the FPGA</b> &nbsp;·&nbsp; Zybo prototype (Zynq-7010, xc7z010clg400-1) &nbsp;·&nbsp; Group 20 ISAC head",
    20, 10, 1300, 34, "text;html=1;fontSize=20;align=left;verticalAlign=middle;")

# ---------------- host PC + SDR + legend (left column)
pc = box("<b>Host PC (Python)</b><br><br>"
         "<b>gen_vectors.py</b><br>isac_sim scenario → ADC samples (rx_in), reference W, G (ref_in), expected output<br><br>"
         "<b>analyze.py</b> ← out.bin<br>range-time / range-Doppler<br>→ <b>NSP → SET</b> → rotor features → ML",
         20, 70, 250, 270, NOTE.replace("dashed=1;", "") + "fillColor=#f8cecc;strokeColor=#b85450;fontSize=12;")
sdr = box("<b>SDR (transmitter)</b><br>replays <i>tx_frame_sc16.bin</i><br>OTFS → CP-OFDM, 5.85 GHz<br>"
          "<i>same frame = reference for csi_est</i>",
          20, 370, 250, 100, NOTE.replace("dashed=1;", "") + "fillColor=#f8cecc;strokeColor=#b85450;fontSize=12;")
box("<b>Legend</b>", 20, 500, 250, 210, NOTE.replace("dashed=1;", ""))
ly = 530
for name, st in [("AXI4-Stream (data path)", STREAM), ("AXI4 memory-mapped (DDR)", AXIMM),
                 ("AXI4-Lite (control)", LITE), ("configuration wires", CFG), ("JTAG / XSDB", JTAG)]:
    a = box("", 30, ly, 1, 1, "text;"); b = box("", 90, ly, 1, 1, "text;")
    edge(a, b, st.replace("startArrow=block;", "startArrow=none;"))
    box(name, 100, ly - 9, 165, 20, TXT)
    ly += 26
for name, st, y in [("our RTL (Verilog)", RTL, 662), ("Xilinx IP", XIP, 686)]:
    box("", 30, y, 50, 18, st)
    box(name, 100, y, 165, 20, TXT)

box("<b>Later on the VCU118</b><br>• AD9648 → LVDS capture (IBUFDS, IDELAYE3, IDDRE1) replaces the dma_rx input<br>"
    "• reference frame in URAM / DDR4<br>• output over Ethernet / PCIe<br>• 122.88 MHz, real-time<br>"
    "• rx_frontend, FFTs, csi_est, range_mti unchanged",
    20, 730, 250, 170, NOTE)

# ---------------- chip
box("Zybo  ·  Zynq-7010 SoC", 290, 60, 1390, 860, CONT + "fillColor=#fafafa;strokeColor=#333333;")
box("Processing System (PS)", 310, 95, 1350, 205, CONT + "fillColor=#dae8fc;strokeColor=#6c8ebf;")
arm = box("<b>ARM Cortex-A9</b><br><span style='font-size:10px'>idle: XSDB sets registers and starts DMAs over JTAG</span>",
          330, 135, 140, 80, INF)
hp0 = box("<b>S_AXI_HP0</b><br>64-bit DDR port", 330, 235, 140, 50, INF)
ddr = box("<b>DDR3 512 MB</b>", 500, 125, 620, 165, CONT.replace("fontSize=15", "fontSize=13") + "fillColor=#ffffff;strokeColor=#6c8ebf;")
m_rx  = box("<b>rx_in</b> @ 0x1000_0000<br>ADC samples {Q,I}<br>4384 / symbol", 515, 160, 185, 110, MEM)
m_ref = box("<b>ref_in</b> @ 0x1400_0000<br>W (MMSE weight) + G (cancel gain)<br>4096 bins / symbol", 715, 160, 200, 110, MEM)
m_out = box("<b>out</b> @ 0x1C00_0000<br>range profiles<br>256 bins / symbol", 930, 160, 175, 110, MEM)
gp0 = box("<b>M_AXI_GP0</b><br>CPU → registers", 1150, 235, 150, 50, INF)
fclk = box("<b>FCLK0</b> 100 MHz<br>FCLK_RESET0_N", 1320, 235, 150, 50, INF)

box("Programmable Logic (PL)  ·  one 100 MHz clock domain", 310, 320, 1350, 585, CONT + "fillColor=#d5e8d4;strokeColor=#82b366;")
ic_hp = box("<b>ic_hp</b><br>SmartConnect 3 → 1", 330, 355, 150, 55, INF)
ic_gp = box("<b>ic_gp</b><br>SmartConnect 1 → 3", 1150, 355, 150, 55, INF)
rst   = box("<b>rst_ps7</b><br>proc_sys_reset", 1490, 355, 150, 55, INF)

dma_rx  = box("<b>dma_rx</b> (AXI DMA)<br>MM2S: ADC samples →<br>S2MM: ← range profiles<br><span style='font-size:10px'>0x4040_0000</span>",
              330, 495, 170, 120, XIP)
dma_ref = box("<b>dma_ref</b> (AXI DMA)<br>MM2S: W, G (64-bit) →<br><span style='font-size:10px'>0x4041_0000</span>",
              330, 690, 170, 90, XIP)
fe   = box("<b>rx_frontend</b><br>• DC-offset removal<br>• CP removal (288)<br>4384 → 4096 samples", 545, 495, 165, 120, RTL)
f1   = box("<b>fft_ofdm</b><br>FFT 4096<br>forward, ÷1024<br><i>OFDM demodulation</i>", 750, 495, 150, 120, XIP)
csi  = box("<b>csi_est</b><br>• Q = Y·W &nbsp;(MMSE data removal)<br>• CSI = Q − A·G<br>&nbsp; (leakage + clutter cancel)",
           940, 495, 200, 120, RTL)
f2   = box("<b>fft_range</b><br>IFFT 4096<br>÷4096<br><i>CSI → range profile</i>", 1180, 495, 150, 120, XIP)
mti  = box("<b>range_mti</b><br>• keep 256 bins (1.22 m)<br>• MTI: 0-Hz notch<br>• TLAST per packet", 1370, 495, 175, 120, RTL)
regs = box("<b>rx_regs</b> &nbsp;<span style='font-size:10px'>0x43C0_0000</span><br>CTRL / soft reset · CP_LEN · shifts · R_KEEP<br>"
           "FFT scaling words · STATUS flags · symbol counters", 1060, 800, 330, 80, RTL)

# ---------------- edges: JTAG
edge(pc, ddr, JTAG, "JTAG (XSDB): load rx_in, ref_in · read out", pts=[(280, 120), (280, 52), (810, 52)], exit=(1, 0.18), entry=(0.5, 0))
# memory-mapped
edge(hp0, ic_hp, AXIMM, "", exit=(0.5, 1), entry=(0.5, 0))
edge(hp0, ddr, AXIMM, "", exit=(1, 0.5), entry=(0, 0.85))
edge(ic_hp, dma_rx, AXIMM, "M_AXI_MM2S / S2MM", exit=(0.5, 1), entry=(0.3, 0))
edge(ic_hp, dma_ref, AXIMM, "", pts=[(318, 382), (318, 735)], exit=(0, 0.5), entry=(0, 0.5))
# control
edge(gp0, ic_gp, LITE, "", exit=(0.5, 1), entry=(0.5, 0))
edge(arm, gp0, LITE, "", pts=[(490, 175), (490, 112), (1225, 112)], exit=(1, 0.5), entry=(0.5, 0))
edge(ic_gp, regs, LITE, "AXI4-Lite", pts=[(1650, 400), (1650, 840)], exit=(1, 0.8), entry=(1, 0.5))
edge(ic_gp, dma_rx, LITE, "S_AXI_LITE", pts=[(1120, 382), (520, 382), (520, 530)], exit=(0, 0.5), entry=(1, 0.29))
edge(ic_gp, dma_ref, LITE, "", pts=[(1120, 382), (520, 382), (520, 715)], exit=(0, 0.5), entry=(1, 0.28))
edge(fclk, rst, CFG, "clock + reset to all PL blocks", exit=(0.5, 1), entry=(0.5, 0), pts=[(1395, 330), (1565, 330)])
# data path
edge(dma_rx, fe, STREAM, "", exit=(1, 0.55), entry=(0, 0.55))
edge(fe, f1, STREAM, "", exit=(1, 0.55), entry=(0, 0.55))
edge(f1, csi, STREAM, "Y", exit=(1, 0.55), entry=(0, 0.55))
edge(csi, f2, STREAM, "CSI", exit=(1, 0.55), entry=(0, 0.55))
edge(f2, mti, STREAM, "", exit=(1, 0.55), entry=(0, 0.55))
edge(mti, dma_rx, STREAM, "range profiles → S2MM → DDR out", pts=[(1457, 460), (470, 460)], exit=(0.5, 0), entry=(0.82, 0))
edge(dma_ref, csi, STREAM, "W, G (in step with Y)", pts=[(1040, 735)], exit=(1, 0.5), entry=(0.5, 1))
# configuration
for blk, x in [(fe, 627), (f1, 825), (f2, 1255), (mti, 1457)]:
    edge(regs, blk, CFG, "", pts=[(1225, 780), (x, 780)], exit=(0.5, 0), entry=(0.5, 1))
edge(regs, csi, CFG, "config + soft reset", pts=[(1225, 780), (1100, 780)], exit=(0.5, 0), entry=(0.8, 1))
box("FFT config words (scaling, direction) are AXI-Stream from rx_regs; status flags and counters go back to rx_regs.",
    560, 830, 470, 40, TXT + "fontColor=#555555;")

xml = ('<mxfile host="app.diagrams.net"><diagram id="rxchain" name="RX chain (Zybo)">'
       '<mxGraphModel dx="1700" dy="960" grid="1" gridSize="10" guides="1" tooltips="1" connect="1" arrows="1" '
       'fold="1" page="1" pageScale="1" pageWidth="1700" pageHeight="940" math="0" shadow="0"><root>'
       '<mxCell id="0"/><mxCell id="1" parent="0"/>' + "".join(cells) + "</root></mxGraphModel></diagram></mxfile>")
open(sys.argv[1], "w", encoding="utf-8").write(xml)

# URL that opens the diagram in diagrams.net
model = xml[xml.index("<mxGraphModel"):xml.index("</diagram>")]
raw = urllib.parse.quote(model, safe="~()*!.'")
c = zlib.compressobj(9, zlib.DEFLATED, -15); comp = c.compress(raw.encode()) + c.flush()
url = "https://app.diagrams.net/?title=rx_chain_block_diagram.drawio#R" + urllib.parse.quote(base64.b64encode(comp).decode(), safe="")
open(sys.argv[1] + ".url.txt", "w").write(url)
print(len(xml), "chars; url", len(url))
