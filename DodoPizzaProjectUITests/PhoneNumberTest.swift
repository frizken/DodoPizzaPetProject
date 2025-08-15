/*
import XCTest


class PhoneNumberUITests: XCTestCase {
    
    override func setUp() {
        super.setUp()
        continueAfterFailure = false
        XCUIApplication().launch() // Запускаем приложение
    }
    
    override func tearDown() {
        XCUIApplication().terminate() // Завершаем приложение
        super.tearDown()
    }
    
    func testPhoneNumberInputOnFourthScreen() {
        let app = XCUIApplication()
        
        let toolbar = app.toolbars["toolbar"]
        XCTAssertTrue(toolbar.waitForExistence(timeout: 10), "Toolbar should exist")
        
        // Шаг 1: На начальном экране нажимаем кнопку "Начать"
        let navigateToProfile = toolbar.buttons["navigateToProfile"]
        XCTAssertTrue(navigateToProfile.waitForExistence(timeout: 5), "Start button should exist")
        navigateToProfile.tap()
        
        // Шаг 2: На экране выбора опций нажимаем "Регистрация"
        let navigateToRegister = app.buttons["navigateToRegister"]
        XCTAssertTrue(navigateToRegister.waitForExistence(timeout: 5), "Register button should exist")
        navigateToRegister.tap()
        
        // Шаг 3: Проверяем, что мы на экране ввода номера телефона
        let phoneField = app.textFields["phoneField"]
        XCTAssertTrue(phoneField.waitForExistence(timeout: 5), "Phone field should exist on the fourth screen")
        
        let selectedNumber = app.buttons["selectedNumber"]
        XCTAssertTrue(selectedNumber.waitForExistence(timeout: 5), "Phone Code Container exist")
        
        
        
        phoneField.tap()

        // Очистка поля
        if let stringValue = phoneField.value as? String {
            let deleteString = String(repeating: XCUIKeyboardKey.delete.rawValue, count: stringValue.count)
            phoneField.typeText(deleteString)
        }

        // Вводим полный номер
        let testPhoneNumber = indexNumberText + phoneNumberText
        phoneField.typeText(testPhoneNumber)

        // Проверяем формат
        let phonePattern = "^\+[1-9]\d{6,14}$"
        let phoneValue = phoneField.value as? String ?? ""
        XCTAssertTrue(phoneValue.range(of: phonePattern, options: .regularExpression) != nil, "Phone number should match valid format")
        /*
        let indexNumberText = selectedNumber.label
        phoneField.tap()
        selectedNumber.tap()
        // Вводим номер телефона
        
        
        let testPhoneNumber = indexNumberText + phoneField.label
        
        phoneField.typeText(testPhoneNumber)
        
        // Проверяем, что введенный текст соответствует формату номера телефона
        let phonePattern = "^\\+[1-9]\\d{6,14}$"
        let phoneValue = phoneField.value as? String ?? ""
        XCTAssertTrue(phoneValue.range(of: phonePattern, options: .regularExpression) != nil, "Phone number should match valid format")
        */
        // Нажимаем кнопку отправки
        let nextScreen = app.buttons["nextScreen"]
        XCTAssertTrue(nextScreen.exists, "Submit button should exist")
        nextScreen.tap()
        
        
    }
}
*/
