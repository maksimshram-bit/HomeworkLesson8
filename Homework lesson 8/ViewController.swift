import UIKit
import SnapKit

class ViewController: UIViewController {

    private let customLabel = UILabel()
    private let customUserLabel = UILabel()
    private let customUserTextField = UITextField()
    private let customPasswordLabel = UILabel()
    private let customPasswordTextField = UITextField()
    private let logInButton = UIButton()
    private let registerButton = UIButton()
    private let backgroundImage = UIImageView(frame: UIScreen.main.bounds)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        customLabel.text = "My Home Control"
        customLabel.textAlignment = .center
        customLabel.font = UIFont.systemFont(ofSize: 34, weight: .semibold)
        customLabel.textColor = .white
        customLabel.alpha = 0.8
        
        customUserLabel.text = "Username"
        customUserLabel.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        customUserLabel.textColor = .white
        customUserLabel.alpha = 0.65
        
        customUserTextField.placeholder = "Please enter your username"
        customUserTextField.borderStyle = .roundedRect
        customUserTextField.textColor = .black
        customUserTextField.backgroundColor = .white
        customUserTextField.layer.cornerRadius = 10
        
        customPasswordLabel.text = "Password"
        customPasswordLabel.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        customPasswordLabel.textColor = .white
        customPasswordLabel.alpha = 0.65
        
        customPasswordTextField.placeholder = "Please enter your password"
        customPasswordTextField.borderStyle = .roundedRect
        customPasswordTextField.textColor = .black
        customPasswordTextField.backgroundColor = .white
        customPasswordTextField.layer.cornerRadius = 10
        
        logInButton.setTitle( "Log in", for: .normal)
        logInButton.setTitleColor(.black, for: .normal)
        logInButton.backgroundColor = .white
        logInButton.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        logInButton.layer.cornerRadius = 10
        logInButton.addTarget(self, action: #selector(didTapLogIn), for: .touchUpInside)
        
        registerButton.setTitle( "Register", for: .normal)
        registerButton.setTitleColor(.white, for: .normal)
        registerButton.titleLabel?.font = UIFont.systemFont(ofSize: 20)
        registerButton.alpha = 0.4
        registerButton.addTarget(self, action: #selector(didTapRegister), for: .touchUpInside)
        
        backgroundImage.contentMode = .scaleAspectFill
        backgroundImage.clipsToBounds = true
        backgroundImage.image = UIImage(named: "HomeBackground")
        
        self.view.addSubview(customLabel)
        self.view.addSubview(customUserLabel)
        self.view.addSubview(customUserTextField)
        self.view.addSubview(customPasswordLabel)
        self.view.addSubview(customPasswordTextField)
        self.view.addSubview(logInButton)
        self.view.addSubview(registerButton)
        self.view.addSubview(backgroundImage)
        
        customLabel.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(70)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(20)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(20)
        }
        
        customUserLabel.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(270)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(30)
        }
        
        customUserTextField.snp.makeConstraints { make in
            make.top.equalTo(customUserLabel.snp.bottom).offset(10)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(40)
            make.height.equalTo(30)
        }
        
        customPasswordLabel.snp.makeConstraints { make in
            make.top.equalTo(customUserTextField.snp.bottom).offset(20)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(30)
        }
        
        customPasswordTextField.snp.makeConstraints { make in
            make.top.equalTo(customPasswordLabel.snp.bottom).offset(10)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(40)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(40)
            make.height.equalTo(30)
        }
        
        logInButton.snp.makeConstraints { make in
            make.top.equalTo(customPasswordLabel.snp.bottom).offset(150)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(130)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(130)
            make.height.equalTo(40)
            make.width.equalTo(20)
            
        }
        
        registerButton.snp.makeConstraints { make in
            make.top.equalTo(logInButton.snp.bottom).offset(155)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(0)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(0)
            make.height.equalTo(30)
            make.width.equalTo(15)
        }
        
        backgroundImage.snp.makeConstraints { make in
            make.edges.equalTo(view)
        }
        
        view.sendSubviewToBack(backgroundImage)
        
    }
    
    @objc private func didTapLogIn() {
        guard let username = customUserTextField.text,
              let password = customPasswordTextField.text else {
            return
        }
        let welcomeVC = WelcomeViewController()
        welcomeVC.username = username
        welcomeVC.modalPresentationStyle = .fullScreen
        present(welcomeVC, animated: true)
        print("Login button tapped")
    }
    
    @objc private func didTapRegister() {
        let registerVC = RegistrationViewController()
        registerVC.modalPresentationStyle = .fullScreen
        present(registerVC, animated: true)
        print("Register button tapped")
    }
}




