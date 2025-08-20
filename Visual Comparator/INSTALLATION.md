# Installation Guide

This guide will help you install all the required dependencies for the Visual Regression Testing project.

## Prerequisites

### 1. Java 11 or Higher

**Windows:**
1. Download OpenJDK 11 or higher from: https://adoptium.net/
2. Run the installer and follow the setup wizard
3. Add Java to your PATH environment variable
4. Verify installation:
   ```cmd
   java -version
   ```

**macOS:**
```bash
# Using Homebrew
brew install openjdk@11

# Or download from: https://adoptium.net/
```

**Linux (Ubuntu/Debian):**
```bash
sudo apt update
sudo apt install openjdk-11-jdk
```

### 2. Maven 3.6 or Higher

**Windows:**
1. Download Maven from: https://maven.apache.org/download.cgi
2. Extract to a directory (e.g., `C:\Program Files\Apache\maven`)
3. Add Maven to your PATH environment variable
4. Verify installation:
   ```cmd
   mvn -version
   ```

**macOS:**
```bash
# Using Homebrew
brew install maven
```

**Linux (Ubuntu/Debian):**
```bash
sudo apt update
sudo apt install maven
```

### 3. Chrome Browser

**Windows:**
1. Download Chrome from: https://www.google.com/chrome/
2. Install and ensure it's up to date

**macOS:**
```bash
# Using Homebrew
brew install --cask google-chrome
```

**Linux (Ubuntu/Debian):**
```bash
wget -q -O - https://dl.google.com/linux/linux_signing_key.pub | sudo apt-key add -
sudo sh -c 'echo "deb [arch=amd64] http://dl.google.com/linux/chrome/deb/ stable main" >> /etc/apt/sources.list.d/google.list'
sudo apt update
sudo apt install google-chrome-stable
```

## Environment Variables (Windows)

### Setting PATH for Java
1. Open System Properties → Advanced → Environment Variables
2. Under System Variables, find or create `JAVA_HOME`
3. Set it to your Java installation path (e.g., `C:\Program Files\Eclipse Adoptium\jdk-11.0.21.9-hotspot`)
4. Add `%JAVA_HOME%\bin` to your PATH variable

### Setting PATH for Maven
1. Open System Properties → Advanced → Environment Variables
2. Under System Variables, find or create `MAVEN_HOME`
3. Set it to your Maven installation path (e.g., `C:\Program Files\Apache\maven`)
4. Add `%MAVEN_HOME%\bin` to your PATH variable

## Verification

After installation, verify all components:

```cmd
# Check Java
java -version

# Check Maven
mvn -version

# Check Chrome (Windows)
"C:\Program Files\Google\Chrome\Application\chrome.exe" --version
```

Expected output:
```
java version "11.0.21" 2023-10-17
OpenJDK Runtime Environment Temurin-11.0.21+9 (build 11.0.21+9)
OpenJDK 64-Bit Server VM Temurin-11.0.21+9 (build 11.0.21+9, mixed mode)

Apache Maven 3.9.5 (57804ffe001d7215b5e7bcb53127883c1637dded)
Maven home: C:\Program Files\Apache\maven
Java version: 11.0.21, vendor: Eclipse Adoptium, runtime: C:\Program Files\Eclipse Adoptium\jdk-11.0.21.9-hotspot\jre
```

## Project Setup

Once all dependencies are installed:

1. **Navigate to the project directory:**
   ```cmd
   cd C:\Users\ASUS\visual-regression-testing
   ```

2. **Build the project:**
   ```cmd
   mvn clean install
   ```

3. **Run the tests:**
   ```cmd
   mvn test
   ```

## Troubleshooting

### Common Issues

1. **"mvn is not recognized"**
   - Ensure Maven is in your PATH
   - Restart command prompt after adding to PATH

2. **"java is not recognized"**
   - Ensure Java is in your PATH
   - Check JAVA_HOME environment variable

3. **Chrome WebDriver issues**
   - Ensure Chrome is installed and up to date
   - Check internet connection for WebDriver downloads

4. **OpenCV native library issues**
   - The project uses WebDriverManager which handles driver downloads automatically
   - Ensure you have internet connection for first run

### Getting Help

If you encounter issues:

1. Check the logs in the `logs/` directory
2. Verify all dependencies are properly installed
3. Ensure you have internet connection for dependency downloads
4. Check the README.md for additional troubleshooting steps

## Next Steps

After successful installation:

1. **Create baseline images:**
   ```cmd
   mvn exec:java -Dexec.mainClass="com.visualregression.BaselineCreator"
   ```

2. **Run visual regression tests:**
   ```cmd
   mvn exec:java -Dexec.mainClass="com.visualregression.Main"
   ```

3. **Or use the provided scripts:**
   ```cmd
   run-tests.bat
   ``` 