/*
 * Processing Equaliser Visualiser
 * 
 * Receives serial data from Arduino formatted as "baseValue,trebleValue,midsValue\n"
 * Displays the real-time potentiometer values as both text metrics and interactive visual bar graphs.
 */

import processing.serial.*;

// Serial communication and potentiometer variables
Serial myPort; 
int baseValue = 0;
int trebleValue = 0;
int midsValue = 0;

void setup() {
  // Set up window canvas size and anti-aliasing
  size(600, 400);
  smooth();
  
  // List available serial ports for configuration
  println("Available Serial Ports:");
  printArray(Serial.list());
  
  // Open the connected Arduino serial port
  // Note: Update Serial.list()[0] index if your Arduino is connected to a different port
  try {
    String portName = Serial.list()[0];
    myPort = new Serial(this, portName, 9600);
    myPort.bufferUntil('\n');
  } catch (Exception e) {
    println("Error initializing serial port. Please check connection.");
  }
}

void draw() {
  // Dark equalizer interface background
  background(24, 28, 36);
  
  // Title Header
  fill(255);
  textAlign(CENTER, TOP);
  textSize(22);
  text("Arduino Sound Equaliser Monitor", width / 2, 20);
  
  // Equalizer Bands Configuration
  int barWidth = 80;
  int maxBarHeight = 220;
  int startY = 320;
  int spacing = 160;
  int startX = (width - (spacing * 2)) / 2;
  
  // Frequency channels setup: {Value, Label, RGB Color}
  drawFrequencyBar(startX, startY, barWidth, maxBarHeight, baseValue, "BASS", color(235, 87, 87));
  drawFrequencyBar(startX + spacing, startY, barWidth, maxBarHeight, midsValue, "MIDS", color(47, 128, 237));
  drawFrequencyBar(startX + spacing * 2, startY, barWidth, maxBarHeight, trebleValue, "TREBLE", color(39, 174, 96));
}

void drawFrequencyBar(int x, int y, int w, int maxH, int rawVal, String label, color barColor) {
  // Map 0-1023 analog reading to pixel height
  float h = map(rawVal, 0, 1023, 0, maxH);
  
  // Bar background track
  fill(40, 45, 56);
  noStroke();
  rect(x - w / 2, y - maxH, w, maxH, 8);
  
  // Dynamic level bar fill
  fill(barColor);
  rect(x - w / 2, y - h, w, h, 8);
  
  // Channel Label
  fill(220);
  textSize(16);
  textAlign(CENTER, BOTTOM);
  text(label, x, y - maxH - 12);
  
  // Value text output below bar
  fill(255);
  textSize(14);
  textAlign(CENTER, TOP);
  text(rawVal + " / 1023", x, y + 10);
}

void serialEvent(Serial myPort) {
  // Read serial data buffer until newline
  String inData = myPort.readStringUntil('\n');
  
  if (inData != null) {
    // Trim whitespace and split comma-separated strings
    String[] values = trim(split(inData, ','));
    
    if (values.length == 3) { 
      // Parse integers for base, treble, and mids
      baseValue = int(values[0]);
      trebleValue = int(values[1]);
      midsValue = int(values[2]);
    }
  }
}
