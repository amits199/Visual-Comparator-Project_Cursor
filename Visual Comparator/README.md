# Visual Regression Testing Project

A comprehensive Java Maven project for visual regression testing using Selenium WebDriver and OpenCV for image comparison. This project automatically captures screenshots of websites, compares them with baseline images, and detects visual differences.

## Features

- **Automated Screenshot Capture**: Uses Selenium WebDriver to capture screenshots of websites
- **Image Comparison**: Uses OpenCV for accurate image comparison and difference detection
- **Baseline Management**: Automatically creates and manages baseline images
- **Difference Visualization**: Generates difference images highlighting visual changes
- **Configurable Tests**: JSON-based configuration for easy test management
- **Comprehensive Reporting**: Detailed test results with execution times and difference percentages
- **Headless Browser Support**: Runs tests in headless mode for CI/CD compatibility

## Project Structure

```
visual-regression-testing/
├── src/
│   ├── main/java/com/visualregression/
│   │   ├── Main.java                    # Main application entry point
│   │   ├── core/
│   │   │   ├── VisualRegressionEngine.java
│   │   │   └── WebDriverManager.java
│   │   ├── model/
│   │   │   └── TestResult.java
│   │   └── utils/
│   │       ├── ConfigManager.java
│   │       └── ImageComparator.java
│   └── test/java/com/visualregression/
│       └── VisualRegressionTest.java
├── baseline-images/                     # Baseline images directory
├── screenshots/                         # Current screenshots directory
├── differences/                         # Difference images directory
├── config.json                          # Configuration file
├── pom.xml                             # Maven configuration
└── README.md                           # This file
```

## Prerequisites

- Java 11 or higher
- Maven 3.6 or higher
- Chrome browser (for WebDriver)
- Internet connection (for downloading dependencies and testing websites)

## Installation

1. **Clone or download the project**:
   ```bash
   git clone <repository-url>
   cd visual-regression-testing
   ```

2. **Install dependencies**:
   ```bash
   mvn clean install
   ```

3. **Verify installation**:
   ```bash
   mvn test
   ```

## Configuration

The project uses a `config.json` file for configuration:

```json
{
  "baselineImagesDir": "baseline-images",
  "screenshotsDir": "screenshots", 
  "differencesDir": "differences",
  "browserWidth": 1920,
  "browserHeight": 1080,
  "waitTimeout": 10,
  "threshold": 0.1,
  "tests": [
    {
      "name": "google_homepage",
      "url": "https://www.google.com",
      "baselineImage": "google_homepage.png"
    }
  ]
}
```

### Configuration Options

- **baselineImagesDir**: Directory for storing baseline images
- **screenshotsDir**: Directory for storing current screenshots
- **differencesDir**: Directory for storing difference images
- **browserWidth/Height**: Browser window dimensions
- **waitTimeout**: Maximum wait time for page loading (seconds)
- **threshold**: Difference threshold (0.1 = 10% difference allowed)
- **tests**: Array of test configurations

## Usage

### Running the Application

1. **Run all tests**:
   ```bash
   mvn exec:java -Dexec.mainClass="com.visualregression.Main"
   ```

2. **Create baseline images** (first time setup):
   ```bash
   mvn exec:java -Dexec.mainClass="com.visualregression.BaselineCreator"
   ```

3. **Run tests with custom configuration**:
   ```bash
   mvn exec:java -Dexec.mainClass="com.visualregression.Main" -Dexec.args="custom-config.json"
   ```

### Running Tests

1. **Run JUnit tests**:
   ```bash
   mvn test
   ```

2. **Run specific test**:
   ```bash
   mvn test -Dtest=VisualRegressionTest#testSingleTestExecution
   ```

### Creating Baseline Images

Before running visual regression tests, you need to create baseline images:

```java
VisualRegressionEngine engine = new VisualRegressionEngine();
engine.createBaselines();
```

This will:
- Navigate to each configured URL
- Take screenshots
- Save them as baseline images

## Output and Results

### Test Results

The application provides detailed test results including:

- **Test Name**: Name of the test
- **URL**: Tested website URL
- **Status**: PASSED or FAILED
- **Difference Percentage**: Percentage of visual differences
- **Execution Time**: Time taken to run the test
- **Screenshot Paths**: Paths to current and baseline images
- **Difference Image**: Path to difference visualization (if differences found)

### Example Output

```
================================================================================
VISUAL REGRESSION TESTING RESULTS
================================================================================

Test: google_homepage
URL: https://www.google.com
Status: PASSED
✓ No visual differences detected
Execution time: 3456ms

Test: github_homepage
URL: https://github.com
Status: FAILED
✗ Visual differences detected:
  - Difference percentage: 15.2%
  - Difference areas: [Visual differences detected]
  - Screenshot saved: screenshots/github_homepage_1234567890.png
  - Difference image: differences/github_homepage_diff_1234567890.png
Execution time: 4123ms

================================================================================
SUMMARY
================================================================================
Total tests: 2
Passed: 1
Failed: 1
Success rate: 50.0%

⚠️  Some tests failed. Check the difference images for details.
```

### Generated Files

- **Screenshots**: Current website screenshots in `screenshots/` directory
- **Baseline Images**: Reference images in `baseline-images/` directory
- **Difference Images**: Visualizations of differences in `differences/` directory

## Customization

### Adding New Tests

1. **Edit config.json**:
   ```json
   {
     "name": "my_website",
     "url": "https://mywebsite.com",
     "baselineImage": "my_website.png"
   }
   ```

2. **Create baseline image**:
   ```bash
   mvn exec:java -Dexec.mainClass="com.visualregression.BaselineCreator"
   ```

### Adjusting Sensitivity

Modify the `threshold` value in `config.json`:
- **0.05**: Very sensitive (5% difference threshold)
- **0.1**: Default (10% difference threshold)
- **0.2**: Less sensitive (20% difference threshold)

### Browser Configuration

Modify browser settings in `config.json`:
```json
{
  "browserWidth": 1920,
  "browserHeight": 1080,
  "waitTimeout": 15
}
```

## Troubleshooting

### Common Issues

1. **WebDriver Issues**:
   - Ensure Chrome browser is installed
   - Check internet connection
   - Verify Chrome version compatibility

2. **Image Comparison Issues**:
   - Ensure OpenCV is properly loaded
   - Check image file permissions
   - Verify image formats (PNG recommended)

3. **Memory Issues**:
   - Increase JVM heap size: `-Xmx2g`
   - Close browser instances properly
   - Clean up temporary files

### Debug Mode

Enable debug logging by adding to `logback.xml`:
```xml
<logger name="com.visualregression" level="DEBUG"/>
```

## Performance Optimization

1. **Parallel Execution**: Run tests in parallel for faster execution
2. **Image Optimization**: Use compressed images for faster comparison
3. **Browser Optimization**: Disable unnecessary browser features
4. **Caching**: Cache baseline images for repeated comparisons

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For issues and questions:
1. Check the troubleshooting section
2. Review the logs for error messages
3. Create an issue with detailed information
4. Include screenshots and configuration files

## Future Enhancements

- [ ] Parallel test execution
- [ ] Mobile device testing
- [ ] Video recording capabilities
- [ ] Integration with CI/CD pipelines
- [ ] Cloud-based baseline storage
- [ ] Advanced difference detection algorithms
- [ ] Custom element testing
- [ ] Performance metrics collection 