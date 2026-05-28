import UIKit
import SnapKit

class RegistrationViewController: UIViewController {
    
    private let registrationLabel: UILabel = {
        let label = UILabel()
        label.text = "Registration Form"
        label.textColor = .white
        label.font = UIFont.boldSystemFont(ofSize: 32)
        return label
    }()
    
    private let usernameLabel: UILabel = {
        let label = UILabel()
        label.text = "Username"
        label.textColor = .white
        label.alpha = 0.65
        label.font = UIFont.boldSystemFont(ofSize: 22)
        return label
    }()
    
    private let passwordLabel: UILabel = {
        let label = UILabel()
        label.text = "Password"
        label.textColor = .white
        label.alpha = 0.65
        label.font = UIFont.boldSystemFont(ofSize: 22)
        return label
    }()
    
    private let confirmPasswordLabel: UILabel = {
        let label = UILabel()
        label.text = "Confirm Password"
        label.textColor = .white
        label.alpha = 0.65
        label.font = UIFont.boldSystemFont(ofSize: 22)
        return label
    }()
    
    private let usernameTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Please enter username"
        textField.borderStyle = .roundedRect
        textField.layer.cornerRadius = 10
        return textField
    }()
    
    private let passwordTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Please enter password"
        textField.borderStyle = .roundedRect
        textField.layer.cornerRadius = 10
        return textField
    }()
    
    private let confirmPasswordTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Please confirm password"
        textField.borderStyle = .roundedRect
        textField.layer.cornerRadius = 10
        return textField
    }()
    
    private let saveButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Save", for: .normal)
        button.backgroundColor = .white
        button.setTitleColor(.black, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        button.layer.cornerRadius = 10
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.view.addSubview(registrationLabel)
        self.view.addSubview(usernameLabel)
        self.view.addSubview(passwordLabel)
        self.view.addSubview(confirmPasswordLabel)
        self.view.addSubview(usernameTextField)
        self.view.addSubview(passwordTextField)
        self.view.addSubview(confirmPasswordTextField)
        self.view.addSubview(saveButton)
        
        let registerScreenImage = UIImageView(frame: UIScreen.main.bounds)
        registerScreenImage.contentMode = .scaleAspectFill
        registerScreenImage.image = UIImage(named: "RegisterScreen")
        view.addSubview(registerScreenImage)
        view.sendSubviewToBack(registerScreenImage)

        registrationLabel.snp.makeConstraints { (make) in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(60)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(30)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(15)
        }
        
        usernameLabel.snp.makeConstraints { (make) in
            make.top.equalTo(registrationLabel.snp.bottom).offset(55)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(45)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(15)
        }
      
        usernameTextField.snp.makeConstraints { (make) in
            make.top.equalTo(usernameLabel.snp.bottom).offset(10)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(45)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(70)
        }
        
        passwordLabel.snp.makeConstraints { (make) in
            make.top.equalTo(usernameTextField.snp.bottom).offset(20)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(45)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(15)
        }
        
        passwordTextField.snp.makeConstraints { (make) in
            make.top.equalTo(passwordLabel.snp.bottom).offset(10)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(45)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(70)
        }
        
        confirmPasswordLabel.snp.makeConstraints { (make) in
            make.top.equalTo(passwordTextField.snp.bottom).offset(20)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(45)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(15)
        }
        
        confirmPasswordTextField.snp.makeConstraints { (make) in
            make.top.equalTo(confirmPasswordLabel.snp.bottom).offset(10)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(45)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(70)
        }
        
        saveButton.snp.makeConstraints { (make) in
            make.top.equalTo(confirmPasswordTextField.snp.bottom).offset(140)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(140)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(150)
            make.height.equalTo(40)
        }
    }
}
