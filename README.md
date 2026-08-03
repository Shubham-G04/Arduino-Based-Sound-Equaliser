# Arduino Based Sound Equaliser

An Arduino-based 3-band sound equalizer control system that measures potentiometer resistance using voltage divider principles and provides real-time visual graphical feedback via a Processing GUI.

[![YouTube Demo Video](https://img.shields.io/badge/YouTube-Watch%20Demo-red?style=for-the-badge&logo=youtube)](https://youtu.be/Os4m4Kd86m8?si=6-sLUQpsdTryDIMl)

---

## 📌 Project Overview

This project reads analog signals from three potentiometers representing **Bass**, **Mids**, and **Treble** equalizer channels connected to an Arduino Uno. Using a voltage divider configuration with a fixed reference resistor (10 kΩ), the system dynamically calculates the resistance values of each potentiometer.

The readings can be viewed in human-readable format via the **Arduino Serial Monitor** or streamed to a **Processing GUI** for dynamic visual bar-graph monitoring in real time.

---

## 🛠️ Hardware Requirements & Wiring

### Hardware Components
* **Microcontroller**: Arduino Uno (or compatible AVR board)
* **Input Sensors**: 3x Potentiometers (Bass, Treble, Mids)
* **Resistors**: 3x 10 kΩ Fixed Resistors
* **Breadboard & Jumper Wires**
* **USB Cable** (for PC communication & power)

### Pin Configuration
| Equaliser Band | Potentiometer | Arduino Pin | Circuit Type |
| :--- | :--- | :--- | :--- |
| **Bass** | Potentiometer 1 | `A1` | Voltage Divider |
| **Treble** | Potentiometer 2 | `A2` | Voltage Divider |
| **Mids** | Potentiometer 3 | `A3` | Voltage Divider |

---

## 📐 Circuit Formula & Calculations

The resistance of each potentiometer is derived from the voltage divider equation:

1. **Analog to Voltage Conversion**:
   $$\text{Voltage} = \left( \frac{\text{Analog Reading}}{1023} \right) \times V_{in}$$
   *(where $V_{in} = 5.0\text{V}$)*

2. **Potentiometer Resistance Calculation**:
   $$R_{\text{pot}} = R_{\text{fixed}} \times \left( \frac{V_{in}}{\text{Voltage}} - 1 \right)$$
   *(where $R_{\text{fixed}} = 10\,000\,\Omega$)*

> [!NOTE]
> A safety threshold check (`Voltage > 0.1V`) is implemented in code to prevent division-by-zero errors when potentiometers are tuned near 0Ω.

---

## 📂 Project Structure

```gfm
Arduino Based Sound Equaliser/
├── .gitignore
├── README.md
├── Images/
│   ├── HW Image 1.png
│   └── HW Image 2.png
├── arduino/
│   └── arduino_equaliser/
│       └── arduino_equaliser.ino
└── processing/
    └── equaliser_visualiser/
        └── equaliser_visualiser.pde
```

---

## 💻 How the Code Works

### 1. Arduino Firmware (`arduino/arduino_equaliser/arduino_equaliser.ino`)
* **Sampling**: Reads analog pins `A1`, `A2`, and `A3` (0 to 1023 range).
* **Resistance Computation**: Converts raw values into physical resistance in Ohms.
* **Output Modes**:
  * **Serial Monitor Mode** (`CSV_OUTPUT_MODE = false`): Prints formatted resistance outputs every 500ms.
  * **Processing GUI Mode** (`CSV_OUTPUT_MODE = true`): Streams raw CSV values `baseValue,trebleValue,midsValue\n` over Serial.

### 2. Processing GUI Visualiser (`processing/equaliser_visualiser/equaliser_visualiser.pde`)
* **Serial Event Parsing**: Listens to COM serial data, splits comma-separated strings into 3 distinct integer values.
* **GUI Render Loop**: Draws real-time equalizer channel bars for **BASS** (Red), **MIDS** (Blue), and **TREBLE** (Green) with numerical values.

---

## 🚀 How to Run

### Step 1: Upload Arduino Sketch
1. Open [`arduino/arduino_equaliser/arduino_equaliser.ino`](arduino/arduino_equaliser/arduino_equaliser.ino) in the **Arduino IDE**.
2. Connect your Arduino board via USB.
3. Select your Board and COM Port under **Tools**.
4. Set `CSV_OUTPUT_MODE = true` if using the Processing visualizer, or `false` for Serial Monitor readouts.
5. Click **Upload**.

### Step 2: Launch Processing Visualizer
1. Install and launch the **Processing IDE** (v3+ or v4+).
2. Open [`processing/equaliser_visualiser/equaliser_visualiser.pde`](processing/equaliser_visualiser/equaliser_visualiser.pde).
3. Ensure the Arduino Serial Monitor is closed (to avoid serial port conflicts).
4. Run the Processing sketch to view the live Sound Equalizer GUI.

---

## 📷 Hardware Setup Images

![Hardware Setup 1](Images/HW%20Image%201.png)

![Hardware Setup 2](Images/HW%20Image%202.png)

---

## 🔗 Resources & References

* 🎬 **Demo Video**: Watch the [YouTube Demonstration Video](https://youtu.be/Os4m4Kd86m8?si=6-sLUQpsdTryDIMl).
