import UIKit

class ViewController: UIViewController {

    // MARK: - IBOutlets
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var answerLabel: UILabel!
    
    // MARK: - Data
    let planetList = ["Mars", "Jupiter", "Saturn", "Neptune"]
    
    let planetFacts = [
        "Mars": "Known as the Red Planet.",
        "Jupiter": "The largest planet in our solar system.",
        "Saturn": "Famous for its beautiful rings.",
        "Neptune": "The farthest planet from the Sun."
    ]
    
    // MARK: - State
    var currentPlanetIndex = 0
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        updatePlanet()
    }
    
    // MARK: - UI Update Logic
    func updatePlanet() {
        
        let planetName = planetList[currentPlanetIndex]
        
        // Load image
        let image = UIImage(named: planetName)
        imageView.image = image
        
        // Reset label
        answerLabel.text = "Tap Show Fact"
        
        // Random background color
        let colors: [UIColor] = [
            .black,
            .systemBlue,
            .systemPurple,
            .darkGray,
            .systemIndigo
        ]
        
        view.backgroundColor = colors.randomElement()
    }

    // MARK: - Actions
    @IBAction func showAnswer(_ sender: Any) {
        
        let planetName = planetList[currentPlanetIndex]
        
        answerLabel.text = planetFacts[planetName]
    }
    
    @IBAction func next(_ sender: Any) {
        
        currentPlanetIndex += 1
        
        if currentPlanetIndex >= planetList.count {
            currentPlanetIndex = 0
        }
        
        updatePlanet()
    }
}
