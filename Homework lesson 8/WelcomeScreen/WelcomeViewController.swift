import UIKit
import SnapKit

class WelcomeViewController: UIViewController {
    
    var username: String?
    
    private let welcomeLabel: UILabel = {
        let welcomeLabel = UILabel()
        welcomeLabel.text = "Welcome, user12314"
        welcomeLabel.textAlignment = .center
        welcomeLabel.font = UIFont.systemFont(ofSize: 30, weight: .semibold)
        welcomeLabel.textColor = .white
        return welcomeLabel
    }()
    
    private let subtitleLabel: UILabel = {
        let subtitleLabel = UILabel()
        subtitleLabel.text = "Appartment control page🏠"
        subtitleLabel.textAlignment = .center
        subtitleLabel.textColor = .white
        subtitleLabel.font = UIFont.systemFont(ofSize: 24, weight: .regular)
        return subtitleLabel
    }()
    
    private let lightLabel: UILabel = {
        let lightLabel = UILabel()
        lightLabel.text = "Lights"
        lightLabel.textColor = .white
        lightLabel.alpha = 0.65
        lightLabel.font = UIFont.systemFont(ofSize: 20, weight: .regular)
        return lightLabel
    }()
    
    private let doorLabel: UILabel = {
        let doorLabel = UILabel()
        doorLabel.text = "Door"
        doorLabel.textColor = .white
        doorLabel.alpha = 0.65
        doorLabel.font = UIFont.systemFont(ofSize: 20, weight: .regular)
        return doorLabel
    }()
    
    private let acLabel: UILabel = {
        let acLabel = UILabel()
        acLabel.text = "A/C"
        acLabel.textColor = .white
        acLabel.alpha = 0.65
        acLabel.font = UIFont.systemFont(ofSize: 20, weight: .regular)
        return acLabel
    }()
    
    private let temperatureLabel: UILabel = {
        let temperatureLabel = UILabel()
        temperatureLabel.text = "Temperature"
        temperatureLabel.textColor = .white
        temperatureLabel.alpha = 0.65
        temperatureLabel.font = UIFont.systemFont(ofSize: 20, weight: .regular)
        return temperatureLabel
    }()
    
    private let degreeLabel: UILabel = {
        let degreeLabel = UILabel()
        degreeLabel.text = "21°C"
        degreeLabel.textColor = .white
        degreeLabel.alpha = 0.65
        degreeLabel.font = UIFont.systemFont(ofSize: 20, weight: .regular)
        return degreeLabel
    }()
    
    private let ligthSegmented: UISegmentedControl = {
        let lightSegmented = UISegmentedControl(items: ["On", "Off"])
        lightSegmented.selectedSegmentIndex = 0
        lightSegmented.layer.cornerRadius = 10
        return lightSegmented
    }()
    
    private let doorSegmented: UISegmentedControl = {
        let doorSegmented = UISegmentedControl(items: ["Lock", "Unlock"])
        doorSegmented.selectedSegmentIndex = 0
        doorSegmented.layer.cornerRadius = 10
        return doorSegmented
    }()
    
    private let acSegmented: UISegmentedControl = {
        let acSegmented = UISegmentedControl(items: ["Auto", "On", "Off"])
        acSegmented.selectedSegmentIndex = 0
        acSegmented.layer.cornerRadius = 10
        return acSegmented
    }()
    
    private let temperatureSlider: UISlider = {
        let temperatureSlider = UISlider()
        temperatureSlider.minimumValue = 0
        temperatureSlider.maximumValue = 30
        temperatureSlider.value = 22
        return temperatureSlider
    }()
    
    private let alarmButton: UIButton = {
        let alarmButton = UIButton(type: .system)
        alarmButton.setTitleColor(UIColor.black, for: .normal)
        alarmButton.backgroundColor = .white
        alarmButton.setTitle("Alarm", for: .normal)
        alarmButton.layer.cornerRadius = 10
        return alarmButton
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.view.addSubview(welcomeLabel)
        self.view.addSubview(subtitleLabel)
        self.view.addSubview(lightLabel)
        self.view.addSubview(doorLabel)
        self.view.addSubview(ligthSegmented)
        self.view.addSubview(doorSegmented)
        self.view.addSubview(acLabel)
        self.view.addSubview(acSegmented)
        self.view.addSubview(temperatureLabel)
        self.view.addSubview(temperatureSlider)
        self.view.addSubview(alarmButton)
        self.view.addSubview(degreeLabel)
        
        let welcomeScreenImage = UIImageView(frame: UIScreen.main.bounds)
        welcomeScreenImage.contentMode = .scaleAspectFill
        welcomeScreenImage.image = UIImage(named: "welcomScreen")
        view.addSubview(welcomeScreenImage)
        view.sendSubviewToBack(welcomeScreenImage)
        
        welcomeLabel.snp.makeConstraints { (make) in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(30)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(10)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(10)
        }
        
        subtitleLabel.snp.makeConstraints { (make) in
            make.top.equalTo(welcomeLabel.snp.bottom).offset(20)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(30)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(30)
        }
        
        lightLabel.snp.makeConstraints { (make) in
            make.top.equalTo(subtitleLabel.snp.bottom).offset(60)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(30)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(30)
        }
        
        doorLabel.snp.makeConstraints { (make) in
            make.top.equalTo(ligthSegmented.snp.bottom).offset(30)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(30)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(30)
        }
        
        acLabel.snp.makeConstraints { (make) in
            make.top.equalTo(doorSegmented.snp.bottom).offset(30)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(30)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(30)
        }
    
        temperatureLabel.snp.makeConstraints { (make) in
            make.top.equalTo(acSegmented.snp.bottom).offset(40)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(30)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(30)
        }
        
        degreeLabel.snp.makeConstraints { make in
            make.top.equalTo(temperatureLabel.snp.bottom).offset(18)
            make.leading.equalTo(temperatureSlider.snp.trailing).offset(30)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(10)
        }
        
        ligthSegmented.snp.makeConstraints { (make) in
            make.top.equalTo(lightLabel.snp.bottom).offset(15)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(30)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(130)
        }
        
        doorSegmented.snp.makeConstraints { (make) in
            make.top.equalTo(doorLabel.snp.bottom).offset(15)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(30)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(130)
        }
        
        acSegmented.snp.makeConstraints { (make) in
            make.top.equalTo(acLabel.snp.bottom).offset(15)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(30)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(130)
        }
        
        temperatureSlider.snp.makeConstraints { (make) in
            make.top.equalTo(temperatureLabel.snp.bottom).offset(15)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(30)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(160)
        }
        
        alarmButton.snp.makeConstraints { (make) in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.bottom).inset(95)
            make.leading.equalTo(view.safeAreaLayoutGuide.snp.leading).offset(30)
            make.trailing.equalTo(view.safeAreaLayoutGuide.snp.trailing).inset(300)
            make.height.equalTo(40)
        }
    }
}


