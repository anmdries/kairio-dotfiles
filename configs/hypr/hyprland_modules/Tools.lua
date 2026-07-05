-- PERMISOS DE CAPTURA
-- 🟢 Captura + editor (tipo Flameshot)
hl.bind("Print", hl.dsp.exec_cmd('hyprshot -m region -o ~/Pictures/Screenshots --clipboard-only | satty -f -'))
