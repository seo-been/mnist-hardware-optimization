import tkinter as tk
from tkinter import ttk
from PIL import Image
import socket
import struct
import serial
import serial.tools.list_ports
import threading
import time
import numpy as np
import threading

SERVER_IP = "192.168.1.10"
SERVER_PORT = 1000
BATCH = 1024

DEFAULT_BAUD = 9600

class DrawingApp:
    def __init__(self, root):
        self.root = root
        self.root.title("MSIS LAB Drawing")
        self.canvas_size = 280
        self.grid_size = 28
        self.cell_size = self.canvas_size // self.grid_size
        self.brush_size = 18
        self.mode = "idle"
        self.image = Image.new("RGB", (self.canvas_size, self.canvas_size), "white")
        self.drawing = False

        # 상단 라벨
        self.title_label = tk.Label(root, text="MSIS LAB", font=("Arial", 22, "bold"), fg="#2d3e50")
        self.title_label.pack(pady=(22, 14))

        # 전체 프레임(왼쪽: 그림판, 오른쪽: 터미널)
        main_frame = tk.Frame(root)
        main_frame.pack()

        # 왼쪽: 그림판+버튼
        left_frame = tk.Frame(main_frame)
        left_frame.pack(side=tk.LEFT, padx=10, pady=10)

        self.draw_btn = tk.Button(
            left_frame, text="DRAW", width=10, height=2, font=("Arial", 12, "bold"),
            command=self.set_draw_mode, relief="ridge", bd=2,
            bg="#1e88e5", fg="white", activebackground="#2e7d32"
        )
        self.draw_btn.grid(row=1, column=0, padx=(10,2), pady=(0, 150))

        self.erase_btn = tk.Button(
            left_frame, text="ERASE", width=10, height=2, font=("Arial", 12, "bold"),
            command=self.erase_canvas, relief="ridge", bd=2,
            bg="#e53935", fg="white", activebackground="#b71c1c"
        )
        self.erase_btn.grid(row=1, column=0, padx=(10,2), pady=(50, 0))

        self.weight_btn = tk.Button(
            left_frame, text="LOAD\nWEIGHT", width=10, height=2, font=("Arial", 12, "bold"),
            command=self.load_weight, relief="ridge", bd=2,
            bg="#6d4c41", fg="white", activebackground="#4e342e"
        )
        self.weight_btn.grid(row=0, column=1, padx=5, pady=5)

        self.image_btn = tk.Button(
            left_frame, text="LOAD\nIMAGE", width=10, height=2, font=("Arial", 12, "bold"),
            command=self.load_image, relief="ridge", bd=2,
            bg="#00897b", fg="white", activebackground="#00695c"
        )
        self.image_btn.grid(row=0, column=2, padx=5, pady=5)

        self.run_btn = tk.Button(
            left_frame, text="RUN", width=10, height=2, font=("Arial", 12, "bold"),
            command=self.run, relief="ridge", bd=2,
            bg="#43a047", fg="white", activebackground="#2e7d32"
        )
        self.run_btn.grid(row=0, column=3, padx=5, pady=5)

        self.validation_btn = tk.Button(
            left_frame, text="VAILIDATION", width=10, height=2, font=("Arial", 12, "bold"),
            command=self.start_validation, relief="ridge", bd=2,
            bg="#43a047", fg="white", activebackground="#2e7d32"
        )
        self.validation_btn.grid(row=0, column=4, padx=5, pady=5)

        self.canvas = tk.Canvas(left_frame, width=self.canvas_size, height=self.canvas_size, bg="white", bd=2, highlightthickness=0)
        self.canvas.grid(row=1, column=1, columnspan=5, pady=(10, 5))

        self.canvas.bind("<B1-Motion>", self.draw)
        self.canvas.bind("<Button-1>", self.start_draw)
        self.canvas.bind("<ButtonRelease-1>", self.end_draw)

        # 오른쪽: 시리얼 터미널
        right_frame = tk.Frame(main_frame)
        right_frame.pack(side=tk.LEFT, padx=10, pady=10)

        term_label = tk.Label(right_frame, text="Serial Terminal", font=("Arial", 13, "bold"))
        term_label.pack(pady=(0, 5))

        # 포트/보레이트 선택
        port_frame = tk.Frame(right_frame)
        port_frame.pack(pady=3)

        tk.Label(port_frame, text="Port:").grid(row=0, column=0, padx=2)
        self.port_var = tk.StringVar()
        self.port_combo = ttk.Combobox(port_frame, textvariable=self.port_var, width=10, state="readonly")
        self.port_combo.grid(row=0, column=1, padx=2)
        self.refresh_ports()

        tk.Label(port_frame, text="Baud:").grid(row=0, column=2, padx=2)
        self.baud_var = tk.StringVar(value=str(DEFAULT_BAUD))
        self.baud_combo = ttk.Combobox(port_frame, textvariable=self.baud_var, width=8, state="readonly")
        self.baud_combo['values'] = ("9600", "19200", "38400", "57600", "115200", "230400", "460800", "921600")
        self.baud_combo.grid(row=0, column=3, padx=2)
        self.baud_combo.set(str(DEFAULT_BAUD))

        self.connect_serial_btn = tk.Button(port_frame, text="Connect", command=self.start_serial_terminal)
        self.connect_serial_btn.grid(row=0, column=4, padx=4)

        self.refresh_btn = tk.Button(port_frame, text="⟳", width=2, command=self.refresh_ports)
        self.refresh_btn.grid(row=0, column=5, padx=2)

        self.term_text = tk.Text(right_frame, width=46, height=22, font=("Consolas", 10), bg="#222", fg="#0f0")
        self.term_text.pack()
        self.term_text.insert(tk.END, "=== Serial Terminal Ready ===\n")
        self.term_text.config(state=tk.DISABLED)

        # 상태 메시지
        self.status_label = tk.Label(left_frame, text="", font=("Arial", 11), fg="#555", pady=8)
        self.status_label.grid(row=2, column=0, columnspan=5, pady=(10, 0))

        self.set_idle_mode()

        # 시리얼 쓰레드
        self.serial_thread = None
        self.serial_alive = False
        self.serial_port = None

    def refresh_ports(self):
        ports = [port.device for port in serial.tools.list_ports.comports()]
        self.port_combo['values'] = ports
        if ports:
            self.port_combo.set(ports[0])
        else:
            self.port_combo.set("")

    def set_draw_mode(self):
        self.mode = "draw"
        self.draw_btn.config(state="disabled", bg="#388e3c")
        self.erase_btn.config(state="normal", bg="#f44336")
        self.run_btn.config(state="normal", bg="#2196f3")
        self.status_label.config(text="Drawing mode: You can draw with the mouse.")

    def set_idle_mode(self):
        self.mode = "idle"
        self.draw_btn.config(state="normal", bg="#4caf50")
        self.erase_btn.config(state="normal", bg="#f44336")
        self.run_btn.config(state="normal", bg="#2196f3")
        self.status_label.config(text="Press DRAW to start drawing.")

    def erase_canvas(self):
        self.canvas.delete("all")
        self.image = Image.new("RGB", (self.canvas_size, self.canvas_size), "white")
        self.set_idle_mode()
        self.status_label.config(text="Canvas has been cleared.")

    def start_draw(self, event):
        if self.mode != "draw":
            return
        self.drawing = True
        self.draw(event)

    def end_draw(self, event):
        self.drawing = False

    def draw(self, event):
        if not self.drawing or self.mode != "draw":
            return
        x, y = event.x, event.y
        r = self.brush_size // 2
        color = "black"
        rgb = (0, 0, 0)
        self.canvas.create_oval(x - r, y - r, x + r, y + r, fill=color, outline=color)
        
        for dx in range(-r, r + 1):
            for dy in range(-r, r + 1):
                px, py = x + dx, y + dy
                if 0 <= px < self.canvas_size and 0 <= py < self.canvas_size:
                    self.image.putpixel((px, py), rgb)

    def load_weight(self):
        client_socket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        client_socket.setsockopt(socket.SOL_SOCKET, socket.SO_SNDBUF, 131072)
        size = client_socket.getsockopt(socket.SOL_SOCKET, socket.SO_SNDBUF)
        print(f"Socket send buffer size: {size} bytes")
        try:
            client_socket.connect((SERVER_IP, SERVER_PORT))
        except ConnectionRefusedError:
            self.status_label.config(text="서버에 연결할 수 없습니다.", fg="red")
            return
        
        client_socket.sendall(b"WEIGHT")
        buffer = bytearray()

        with open("int_weight.txt", "r") as f:
            for idx, line in enumerate(f):
                line = line.strip()
                if not line:
                    continue
                value = int(line, 16)
                buffer += struct.pack('<I', value)
                if (idx + 1) % BATCH == 0:
                    client_socket.sendall(buffer)
                    buffer = bytearray()
            # 남은 데이터 전송
            if buffer:
                client_socket.sendall(buffer)

        client_socket.close()

    def load_image(self):
        client_socket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        small_img = self.image.resize((self.grid_size, self.grid_size), Image.BILINEAR)
        try:
            client_socket.connect((SERVER_IP, SERVER_PORT))
        except ConnectionRefusedError:
            self.status_label.config(text="서버에 연결할 수 없습니다.", fg="red")
            return
        
        client_socket.sendall(b"IMAGE")
        buffer = bytearray()
        count = 0
        for y in range(self.grid_size):
            for x in range(self.grid_size):
                r, g, b = small_img.getpixel((x, y))
                gray = 0.299 * r + 0.587 * g + 0.114 * b
                quant = int(round((1 - (gray / 255.0)) * 64))  # 칠한 부분이 64, 배경이 0
                buffer += struct.pack('<I', quant)
                count += 1
                if count % BATCH == 0:
                    client_socket.sendall(buffer)
                    
                    
                    buffer = bytearray()
        if buffer:
            client_socket.sendall(buffer)

        client_socket.close()


    def run(self):
        client_socket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)

        try:
            client_socket.connect((SERVER_IP, SERVER_PORT))
        except ConnectionRefusedError:
            self.status_label.config(text="서버에 연결할 수 없습니다.", fg="red")
            return
        
        client_socket.sendall(b"START")
        client_socket.close()

    def start_serial_terminal(self):
        if self.serial_alive:
            self.append_terminal("[이미 시리얼 터미널이 실행 중입니다]\n")
            return
        port = self.port_var.get()
        baud = self.baud_var.get()
        if not port or not baud:
            self.append_terminal("[포트와 보레이트를 선택하세요]\n")
            return
        self.serial_alive = True
        self.serial_thread = threading.Thread(target=self.serial_terminal, args=(port, int(baud)), daemon=True)
        self.serial_thread.start()

    def serial_terminal(self, port, baud):
        try:
            # self.ser = serial.Serial(port, baud, timeout=0.1)
            self.ser = serial.Serial(port, baud, timeout=0)
        except Exception as e:
            self.append_terminal(f"[시리얼 연결 실패] {e}\n")
            self.serial_alive = False
            return
        self.append_terminal(f"[시리얼 연결 성공: {port} {baud}bps]\n")
        try:
            while self.serial_alive:
                data = self.ser.readline()
                if data:
                    try:
                        text = data.decode(errors="ignore")
                    except Exception:
                        text = str(data)
                    self.append_terminal(text)

        except Exception as e:
            self.append_terminal(f"\n[시리얼 에러] {e}\n")
        finally:
            self.ser.close()
            self.append_terminal("[시리얼 연결 종료]\n")
            self.serial_alive = False

    def append_terminal(self, text):
        self.term_text.config(state=tk.NORMAL)
        self.term_text.insert(tk.END, text)
        self.term_text.see(tk.END)
        self.term_text.config(state=tk.DISABLED)


    def load_mnist_images(self, filename):
        with open(filename, 'rb') as f:
            magic, num, rows, cols = struct.unpack(">IIII", f.read(16))
            images = np.frombuffer(f.read(), dtype=np.uint8).reshape(num, rows, cols)
        return images

    def load_mnist_labels(self, filename):
        with open(filename, 'rb') as f:
            magic, num = struct.unpack(">II", f.read(8))
            labels = np.frombuffer(f.read(), dtype=np.uint8)
        return labels

    def validation(self):

        images = self.load_mnist_images("t10k-images-idx3-ubyte")
        labels = self.load_mnist_labels("t10k-labels-idx1-ubyte")

        client_socket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        try:
            client_socket.connect((SERVER_IP, SERVER_PORT))
        except ConnectionRefusedError:
            print("서버에 연결할 수 없습니다.")
            return

        client_socket.sendall(b"VALIDATION")

        for i in range(len(images)):
            print(f"{i+1} / {len(images)}")
            buffer = bytearray()
            count = 0

            # b코드처럼 라벨(0~9)을 첫 바이트로 전송
            label = labels[i]
            if label > 9:
                label = 0  # 안전하게 0~9 범위로 제한
            buffer += bytes([label])
            count += 1

            # 이미지 리사이즈 및 양자화
            image = Image.fromarray(images[i])
            small_img = image.resize((self.grid_size, self.grid_size))

            for y in range(self.grid_size):
                for x in range(self.grid_size):
                    # MNIST는 흑백이므로 gray만 추출
                    gray = small_img.getpixel((x, y))
                    quant = int(np.round((gray / 255.0) * 64))
                    buffer += struct.pack('<I', quant)
                    count += 1
                    if count % BATCH == 0:
                        client_socket.sendall(buffer)
                        buffer = bytearray()

            if buffer:
                client_socket.sendall(buffer)

            # ACK 대기
            while True:
                ack = client_socket.recv(16)
                if ack == b'ACK':
                    break

        client_socket.close()

    def start_validation(self):
        threading.Thread(target=self.validation, daemon=True).start()

if __name__ == "__main__":
    
    root = tk.Tk()
    app = DrawingApp(root)
    root.mainloop()
