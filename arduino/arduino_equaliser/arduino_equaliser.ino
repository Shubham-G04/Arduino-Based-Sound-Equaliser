/*
 * Arduino Based Sound Equaliser
 * 
 * Reads analog inputs from three potentiometers (Bass: A1, Treble: A2, Mids: A3).
 * Calculates resistance values using a voltage divider formula with a 10k fixed resistor.
 * Prints calculated resistances to Serial Monitor or outputs comma-separated values for Processing GUI.
 */

// Pin configurations for potentiometers
const int basePin = A1;     // Pin for Bass potentiometer
const int treblePin = A2;   // Pin for Treble potentiometer
const int midsPin = A3;     // Pin for Mids potentiometer

// Variables for analog readings (0 - 1023)
int baseValue = 0;
int trebleValue = 0;
int midsValue = 0;

// Resistance variables
float baseResistance = 0.0;
float trebleResistance = 0.0;
float midsResistance = 0.0;

// Circuit constants
const float fixedResistor = 10000.0; // Fixed resistor value in ohms (10kΩ)
const float V_in = 5.0;              // Input reference voltage (5V)

// Configuration: Set to true for Processing visualizer (CSV format), false for Serial Monitor readout
const bool CSV_OUTPUT_MODE = false;

void setup() {
  Serial.begin(9600);  // Initialize serial communication at 9600 baud rate
}

void loop() {
  // Read analog values from potentiometers
  baseValue = analogRead(basePin);
  trebleValue = analogRead(treblePin);
  midsValue = analogRead(midsPin);

  if (CSV_OUTPUT_MODE) {
    // Send formatted CSV string for Processing visualizer: baseValue,trebleValue,midsValue
    Serial.print(baseValue);
    Serial.print(",");
    Serial.print(trebleValue);
    Serial.print(",");
    Serial.println(midsValue);
  } else {
    // Calculate voltages (0.0 to 5.0V)
    float baseVoltage = (baseValue / 1023.0) * V_in;
    float trebleVoltage = (trebleValue / 1023.0) * V_in;
    float midsVoltage = (midsValue / 1023.0) * V_in;

    // Calculate resistances using voltage divider formula: R_pot = R_fixed * (V_in / V_out - 1)
    baseResistance = (baseVoltage > 0.1) ? fixedResistor * (V_in / baseVoltage - 1) : 0;
    trebleResistance = (trebleVoltage > 0.1) ? fixedResistor * (V_in / trebleVoltage - 1) : 0;
    midsResistance = (midsVoltage > 0.1) ? fixedResistor * (V_in / midsVoltage - 1) : 0;

    // Print calculated resistances to Serial Monitor
    Serial.print("Base Potentiometer Resistance: ");
    Serial.print(baseResistance);
    Serial.println(" Ohms");

    Serial.print("Treble Potentiometer Resistance: ");
    Serial.print(trebleResistance);
    Serial.println(" Ohms");

    Serial.print("Mids Potentiometer Resistance: ");
    Serial.print(midsResistance);
    Serial.println(" Ohms");
    Serial.println("----------------------------------------");
  }

  // Stability delay between readings
  delay(500);
}
